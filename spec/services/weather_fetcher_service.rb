RSpec.describe WeatherFetcherService do
  describe '.call' do # Or describe "method_name" for instance methods
    it 'does something and returns the expected result' do
      # Arrange
      allow(some_dependency).to receive(:do_something_else).and_return('processed_data')

      # Act
      result = service_instance.perform('valid_input')

      # Assert
      expect(result).to eq('expected_output')
      expect(some_dependency).to have_received(:do_something_else)
    end
  end

  describe '#callOpenWeather' do
    # Setup code for this test group

    context 'when given valid input' do
      it 'does something and returns the expected result' do
        # Arrange
        allow(some_dependency).to receive(:do_something_else).and_return('processed_data')

        # Act
        result = service_instance.perform('valid_input')

        # Assert
        expect(result).to eq('expected_output')
        expect(some_dependency).to have_received(:do_something_else)
      end
    end
  end
end
