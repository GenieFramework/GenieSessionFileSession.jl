using GenieSessionFileSession
using GenieSession
using Test

@testset "GenieSessionFileSession.jl" begin
    original_path = GenieSessionFileSession.sessions_path()
    test_path = mktempdir()

    try
        GenieSessionFileSession.sessions_path(test_path)
        @test GenieSessionFileSession.sessions_path() == abspath(test_path)

        session = GenieSession.Session("file-session-test")
        @test GenieSessionFileSession.write(session) === session
        @test GenieSessionFileSession.read(session.id) !== nothing
    finally
        GenieSessionFileSession.sessions_path(original_path)
    end
end
