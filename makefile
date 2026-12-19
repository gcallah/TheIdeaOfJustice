# Fetch outline notes from iCloud Drive/Justice (see README).
.PHONY: inbox place
inbox:
	@bin/icloud-inbox

place:
	@bin/icloud-inbox --place
