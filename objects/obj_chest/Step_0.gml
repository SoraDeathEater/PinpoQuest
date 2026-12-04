if (place_meeting(x, y, obj_TEST_PLAYER))
{
    if (!obtained)
    {
        global.collectibles[collectible_ID] = true;
		global.collectObtained++;
        obtained = true;
    }
}