using System.Data.Common;
using MySqlConnector;
using Npgsql;

namespace JobsApi.Data;

public class Database
{
    private readonly string _connectionString;

    public bool IsMySql { get; }

    public Database(IConfiguration configuration)
    {
        var provider = configuration["DatabaseProvider"] ?? "MySql";

        IsMySql = provider == "MySql";

        _connectionString =
            configuration.GetConnectionString(provider)!;
    }

    public async Task<DbConnection> OpenConnectionAsync()
    {
        DbConnection connection = IsMySql
            ? new MySqlConnection(_connectionString)
            : new NpgsqlConnection(_connectionString);

        await connection.OpenAsync();

        return connection;
    }
}