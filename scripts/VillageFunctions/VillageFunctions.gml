// Returns true if Position is too close to any village (within minDistance hexes)
function IsTooCloseToAVillage(Position)
{
    var minDistance = WorldSettings.MinimumDistanceBetweenVillages;

    for (var i = 0; i < array_length(World.Villages); i++)
    {
        var Village = World.Villages[i];
        var dist = HexDistance(Position, Village.Position);
        if (dist < minDistance)
        {
            return true;
        }
    }
    return false;
}

// Returns true if (x,y) is within given hex distances from any village
function IsDistanceFromVillage(XDistance, YDistance, x, y)
{
    var pos = vec2(x, y);

    for (var i = 0; i < array_length(World.Villages); i++)
    {
        var Village = World.Villages[i];
        var dist = HexDistance(pos, Village.Position);

        // For asymmetric distances, you could check separately:
        // if (dist.x < XDistance && dist.y < YDistance) ...
        // But usually hex distance is just one number
        if (dist < max(XDistance, YDistance))
        {
            return true;
        }
    }
    return false;
}