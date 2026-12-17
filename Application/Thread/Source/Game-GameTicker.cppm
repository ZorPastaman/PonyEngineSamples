export module Game:GameTicker;

import std;

import PonyEngine.Application;

export namespace Game
{
	class GameTicker final : private PonyEngine::Application::ITickable
	{
	public:
		[[nodiscard("Pure constructor")]]
		explicit GameTicker(PonyEngine::Application::IApplication& application) noexcept;
		GameTicker(const GameTicker&) = delete;
		GameTicker(GameTicker&&) = delete;

		~GameTicker() noexcept = default;

		[[nodiscard("Pure function")]]
		PonyEngine::Application::ITickable& Tickable() noexcept;

		GameTicker& operator =(const GameTicker&) = delete;
		GameTicker& operator =(GameTicker&&) = delete;

	private:
		virtual void Tick() override;

		PonyEngine::Application::IApplication* application;
	};
}

namespace Game
{
	GameTicker::GameTicker(PonyEngine::Application::IApplication& application) noexcept :
		application{&application}
	{
	}

	PonyEngine::Application::ITickable& GameTicker::Tickable() noexcept
	{
		return *this;
	}

	void GameTicker::Tick()
	{
		int someValue = 0;

		if (application->ThreadRoleCount() > 0uz)
		{
			std::thread anotherThread = application->CreateThread([&]() // Thread function.
			{
				++someValue;
			}, PonyEngine::Application::ThreadParams
			{
				.roleIndex = 0uz // Applies a role to the thread. It applies some priority to the thread.
			});
			anotherThread.join();
		}

		std::thread defaultThread = application->CreateThread([&]()
		{
			++someValue;
		}, PonyEngine::Application::ThreadParams
		{
			.roleIndex = std::nullopt // Default role (no priority applied) is always available.
		});
		defaultThread.join();
	}
}
