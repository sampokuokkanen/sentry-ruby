# frozen_string_literal: true

require "delegate"

module Sentry
  module SDK
    class Logger < SimpleDelegator
      [:debug, :info, :warn, :error, :fatal, :unknown].each do |level|
        define_method(level) do |message = nil, &block|
          __getobj__.public_send(level, LOGGER_PROGNAME) { block ? block.call : message }
        end
      end

      def add(severity, message = nil, progname = nil, &block)
        __getobj__.add(severity, message, LOGGER_PROGNAME) do
          block ? block.call : progname
        end
      end

      alias_method :log, :add

      def <<(message)
        unknown(message)
        self
      end
    end
  end
end
