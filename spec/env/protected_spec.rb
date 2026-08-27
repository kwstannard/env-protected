# frozen_string_literal: true

RSpec.describe Env::Protected do
  around do |spec|
    env = ENV.to_h
    spec.run
    ENV.replace(env)
  end

  it "removes specified variables from subprocesses" do
    ENV.replace({"FOO"=>"ack!", "BAR"=>"ack!", "FINE"=>"okay"})
    ENV.protect!("FOO", "BAR")

    expect(`env`).to_not match(/(FOO|BAR|ack!)/)
    expect(`env`).to match(/FINE/)

    ENV.with("FOO") do
      expect(`env`).to match(/FOO/)
      expect(`env`).to_not match(/BAR/)
    end

    ENV.with("BAR") do
      expect(`env`).to match(/BAR/)
      expect(`env`).to_not match(/FOO/)
    end

    ENV.with("FOO", "BAR") do
      expect(`env`).to match(/FOO/)
      expect(`env`).to match(/BAR/)
    end

    expect(`env`).to_not match(/(FOO|BAR|ack!)/)
  end

  it "example with grouping" do
    pg_group = %w[PGHOST PGDATABASE]
    ENV.replace({"PGDATABASE"=>"ack!", "PGHOST"=>"ack!", "FINE"=>"okay"})
    ENV.protect!(*pg_group)

    expect(`env`).to_not match(/(PGDATABASE|PGHOST|ack!)/)
    expect(`env`).to match(/FINE/)

    ENV.with(*pg_group) do
      expect(`env`).to match(/PGHOST/)
      expect(`env`).to match(/PGDATABASE/)
    end
    expect(`env`).to_not match(/(FOO|BAR|ack!)/)
  end

  it "warns if protecting a non-existent key" do
    expect {
      ENV.protect!("SOMEBADVAR")
    }.to(
      output(/SOMEBADVAR/).to_stderr
    )

    expect {
      ENV.with("NONE") {}
    }.to(
      output(/NONE/).to_stderr
    )
  end
end
