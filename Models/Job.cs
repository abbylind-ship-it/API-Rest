using System.ComponentModel.DataAnnotations;

namespace JobsApi.Models;

public class Job
{
    public int Id { get; set; }

    [Required]
    public string Title { get; set; } = "";

    [Required]
    public string Type { get; set; } = "";

    public string? Description { get; set; }

    [Required]
    public string Location { get; set; } = "";

    [Required]
    public string Salary { get; set; } = "";

    [Required]
    public Company Company { get; set; } = new();
}