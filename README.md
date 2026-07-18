# Roblox CLI

Combined CLI for multiple API services

Created by [@krMaynard](https://github.com/krMaynard) (Kieran Maynard).

## Install

The recommended path installs both the `roblox-pp-cli` binary and the `pp-roblox` agent skill (Claude Code, Codex, Cursor, Gemini CLI, GitHub Copilot, and other agents supported by the upstream [`skills`](https://github.com/vercel-labs/skills) CLI) in one shot:

```bash
npx -y @mvanhorn/printing-press-library install roblox
```

For CLI only (no skill):

```bash
npx -y @mvanhorn/printing-press-library install roblox --cli-only
```

For skill only — installs the skill into the same agents as the default command above, but skips the CLI binary (use this to update or reinstall just the skill):

```bash
npx -y @mvanhorn/printing-press-library install roblox --skill-only
```

To constrain the skill install to one or more specific agents (repeatable — agent names match the [`skills`](https://github.com/vercel-labs/skills) CLI):

```bash
npx -y @mvanhorn/printing-press-library install roblox --agent claude-code
npx -y @mvanhorn/printing-press-library install roblox --agent claude-code --agent codex
```

### Without Node (Go fallback)

If `npx` isn't available (no Node, offline), install the CLI directly via Go (requires Go 1.26.5 or newer):

```bash
go install github.com/mvanhorn/printing-press-library/library/media-and-entertainment/roblox/cmd/roblox-pp-cli@latest
```

This installs the CLI only — no skill.

### Pre-built binary

Download a pre-built binary for your platform from the [latest release](https://github.com/mvanhorn/printing-press-library/releases/tag/roblox-current). On macOS, clear the Gatekeeper quarantine: `xattr -d com.apple.quarantine <binary>`. On Unix, mark it executable: `chmod +x <binary>`.

<!-- pp-hermes-install-anchor -->
## Install for Hermes

Install the CLI binary first. The installer writes binaries to a per-user managed bin directory by default: `$HOME/.local/bin` on macOS/Linux and `%LOCALAPPDATA%\Programs\PrintingPress\bin` on Windows.

```bash
npx -y @mvanhorn/printing-press-library install roblox --cli-only
```

Then install the focused Hermes skill.

From the Hermes CLI:

```bash
hermes skills install mvanhorn/printing-press-library/cli-skills/pp-roblox --force
```

Inside a Hermes chat session:

```bash
/skills install mvanhorn/printing-press-library/cli-skills/pp-roblox --force
```

Restart the Hermes session or gateway if the newly installed skill is not visible immediately.

## Install for OpenClaw
Install both the CLI binary and the focused OpenClaw skill. The installer defaults binaries to a per-user bin directory (`$HOME/.local/bin` on macOS/Linux, `%LOCALAPPDATA%\Programs\PrintingPress\bin` on Windows):

```bash
npx -y @mvanhorn/printing-press-library install roblox --agent openclaw
```

Restart the OpenClaw session or gateway if the newly installed skill is not visible immediately.

## Use with Claude Desktop

This CLI ships an [MCPB](https://github.com/modelcontextprotocol/mcpb) bundle — Claude Desktop's standard format for one-click MCP extension installs (no JSON config required).

To install:

1. Download the `.mcpb` for your platform from the [latest release](https://github.com/mvanhorn/printing-press-library/releases/tag/roblox-current).
2. Double-click the `.mcpb` file. Claude Desktop opens and walks you through the install.

Requires Claude Desktop 1.0.0 or later. Pre-built bundles ship for macOS Apple Silicon (`darwin-arm64`) and Windows (`amd64`, `arm64`); for other platforms, use the manual config below.

<details>
<summary>Manual JSON config (advanced)</summary>

If you can't use the MCPB bundle (older Claude Desktop, unsupported platform), install the MCP binary and configure it manually.


```bash
go install github.com/mvanhorn/printing-press-library/library/media-and-entertainment/roblox/cmd/roblox-pp-mcp@latest
```

Add to your Claude Desktop config (`~/Library/Application Support/Claude/claude_desktop_config.json`):

```json
{
  "mcpServers": {
    "roblox": {
      "command": "roblox-pp-mcp"
    }
  }
}
```

</details>

## Quick Start

### 1. Install

See [Install](#install) above.

### 2. Verify Setup

```bash
roblox-pp-cli doctor
```

This checks your configuration.

### 3. Try Your First Command

```bash
roblox-pp-cli asset-thumbnail-animated --asset-id 42
```

## Usage

Run `roblox-pp-cli --help` for the full command reference and flag list.

## Commands

### asset-thumbnail-animated

Manage asset thumbnail animated

- **`roblox-pp-cli asset-thumbnail-animated`** - Thumbnails asset animated.

### asset-to-category

Manage asset to category

- **`roblox-pp-cli asset-to-category`** - Lists a mapping for assets to category IDs to convert from inventory ID to catalog ID. Creates a mapping to link 'Get More' button in inventory page to the relevant catalog page.

### asset-to-subcategory

Manage asset to subcategory

- **`roblox-pp-cli asset-to-subcategory`** - Lists a mapping for assets to subcategory IDs to convert from inventory ID to catalog ID. Creates a mapping to link 'Get More' button in inventory page to the relevant catalog page.

### assets

Manage assets

- **`roblox-pp-cli assets`** - Thumbnails assets.

### assets-thumbnail-3d

Manage assets thumbnail 3d

- **`roblox-pp-cli assets-thumbnail-3d`** - Thumbnails assets.

### avatar

Manage avatar

- **`roblox-pp-cli avatar create`** - Requests the authenticated user's thumbnail be redrawn.
- **`roblox-pp-cli avatar create-setbodycolors`** - Sets the authenticated user's body colors.
- **`roblox-pp-cli avatar create-setplayeravatartype`** - This is the avatar type chosen on the Avatar page. Some games can override this and force your character to be R6 or R15.
- **`roblox-pp-cli avatar create-setscales`** - Sets the authenticated user's scales.
- **`roblox-pp-cli avatar list`** - Returns details about the authenticated user's avatar.
- **`roblox-pp-cli avatar list-metadata`** - Returns metadata used by the avatar page of the website.

### avatar-2

Manage avatar 2

- **`roblox-pp-cli avatar-2 create`** - Sets the authenticated user's body colors.
- **`roblox-pp-cli avatar-2 create-setwearingassets`** - Only allows items that you own, are not expired, and are wearable asset types.
Any assets being worn before this method is called are automatically removed.
- **`roblox-pp-cli avatar-2 get`** - Includes assets, bodycolors, and playerAvatarType.
- **`roblox-pp-cli avatar-2 get-users`** - Gets a list of outfits for the specified user.
- **`roblox-pp-cli avatar-2 list`** - Returns details about the authenticated user's avatar.

### avatar-outfits

Manage avatar outfits

- **`roblox-pp-cli avatar-outfits create`** - Fails if any of the assetIds are not owned by the user, or not wearable types.
The name property of the request is optional as one will be auto-generated when the request has a null name.
- **`roblox-pp-cli avatar-outfits update`** - Fails if the user does not own any of the assetIds or if they are not wearable asset types.
Accepts partial updates.

### avatar-rules

Manage avatar rules

- **`roblox-pp-cli avatar-rules`** - BodyColorsPalette is a list of valid brickColors you can choose for your avatar.
WearableAssetTypes contains a list of asset types with names, ids, and the maximum number that you can wear at a time.
Does not include packages because they cannot be worn on your avatar directly.
PlayerAvatarTypes are the types of avatars you can choose between.

### avatar-users

Manage avatar users


### badges

Manage badges

- **`roblox-pp-cli badges`** - Thumbnails badge icons.

### badges-2

Manage badges 2

- **`roblox-pp-cli badges-2 get`** - Gets badge information by the badge Id.
- **`roblox-pp-cli badges-2 list`** - Gets metadata about the badges system.
- **`roblox-pp-cli badges-2 update`** - Updates badge configuration.

### badges-user

Manage badges user

- **`roblox-pp-cli badges-user <badgeId>`** - Removes a badge from the authenticated user.

### badges-users

Manage badges users


### batch

Manage batch

- **`roblox-pp-cli batch`** - Returns a list of thumbnails with varying types and sizes

### birthdate

Manage birthdate

- **`roblox-pp-cli birthdate create`** - Update the user's birthdate
- **`roblox-pp-cli birthdate list`** - Get the user's birthdate

### bundles

Manage bundles

- **`roblox-pp-cli bundles`** - Get bundle thumbnails for the given CSV of bundle ids

### catalog

Manage catalog

- **`roblox-pp-cli catalog`** - There is an item count limit per request. Exceeding this returns 400 Bad Request.

### catalog-assets

Manage catalog assets


### catalog-bundles

Manage catalog bundles

- **`roblox-pp-cli catalog-bundles`** - Returns details about the given bundleIds.

### catalog-search

Manage catalog search

- **`roblox-pp-cli catalog-search`** - This endpoint is for search by item type ids.

### catalog-users

Manage catalog users


### categories

Manage categories

- **`roblox-pp-cli categories`** - Lists Category Names and their Ids.

### collectible-items

Manage collectible items


### collections

Manage collections

- **`roblox-pp-cli collections create`** - Adds an item to the appropriate collection
- **`roblox-pp-cli collections delete`** - Removes an item to the appropriate collection

### description

Manage description

- **`roblox-pp-cli description create`** - Update the user's description
- **`roblox-pp-cli description list`** - Get the user's description

### developer-products

Manage developer products

- **`roblox-pp-cli developer-products`** - Thumbnails developer product icons.

### display-names

Manage display names

- **`roblox-pp-cli display-names`** - Validate a display name for a new user.

### economy-user

Manage economy user

- **`roblox-pp-cli economy-user`** - Currency can only be retrieved for the authenticated user.

### favorites

Manage favorites

- **`roblox-pp-cli favorites create`** - Create a favorite for an asset by the authenticated user.
- **`roblox-pp-cli favorites create-users`** - Create a favorite for the bundle by the authenticated user.
- **`roblox-pp-cli favorites delete`** - Delete a favorite for an asset by the authenticated user.
- **`roblox-pp-cli favorites delete-users`** - Delete favorite for the bundle by the authenticated user.
- **`roblox-pp-cli favorites get`** - Gets the favorite count for the given asset Id.
- **`roblox-pp-cli favorites get-bundles`** - Gets the favorite count for the given bundle Id.
- **`roblox-pp-cli favorites get-users`** - Gets the favorite model for the asset and user.
- **`roblox-pp-cli favorites get-users-2`** - Gets the favorite model for the bundle and user.
- **`roblox-pp-cli favorites get-users-3`** - Lists the marketplace assets favorited by a given user with the given assetTypeId.
- **`roblox-pp-cli favorites get-users-4`** - Lists the bundles favorited by a given user with the given bundle subtypeId.Switched to EAAS style pagination cursors since July 2024.

### featured-content

Manage featured content

- **`roblox-pp-cli featured-content create`** - Sets the featured event for a group
- **`roblox-pp-cli featured-content delete`** - Deletes the featured event for a group
- **`roblox-pp-cli featured-content list`** - Gets the featured event for a group

### friends-users

Manage friends users


### game-passes

Manage game passes

- **`roblox-pp-cli game-passes`** - Thumbnails game pass icons.

### game-start-info

Manage game start info

- **`roblox-pp-cli game-start-info`** - The server will call this on game server start to request general information about the universe
This is version 1.1, which returns an entry from the UniverseAvatarType enum.
During mixed mode this may return unreliable results.

### games

Manage games

- **`roblox-pp-cli games get`** - Get games recommendations based on a given universe
- **`roblox-pp-cli games list`** - Gets a list of games' detail
- **`roblox-pp-cli games list-gamesproductinfo`** - Gets a list of games' product info, used to purchase a game
- **`roblox-pp-cli games list-multigetplacedetails`** - Get place details
- **`roblox-pp-cli games list-multigetplayabilitystatus`** - Gets a list of universe playability statuses for the authenticated user

### games-2

Manage games 2


### games-users

Manage games users


### gender

Manage gender

- **`roblox-pp-cli gender create`** - Update the user's gender
- **`roblox-pp-cli gender list`** - Get the user's gender

### groups

Manage groups

- **`roblox-pp-cli groups`** - Fetches thumbnail URLs for a list of groups. Ids that do not correspond to groups will be filtered out.

### groups-2

Manage groups 2

- **`roblox-pp-cli groups-2 create`** - This endpoint will charge Robux for the group purchase.
Accepts "icon" and "coverPhoto" in Files object. Defaults to first file if "icon" is not present.
Http status code 413 is thrown when the group icon file size is too large.
- **`roblox-pp-cli groups-2 create-policies`** - Gets group policy info used for compliance.
- **`roblox-pp-cli groups-2 get`** - Gets group information
- **`roblox-pp-cli groups-2 list`** - Gets Groups contextual information:
Max number of groups a user can be part of.
Current number of groups a user is a member of.
Whether to show/hide certain features based on device type.
- **`roblox-pp-cli groups-2 list-configuration`** - Gets Group configuration contextual information
- **`roblox-pp-cli groups-2 list-search`** - Search for groups by keyword.
- **`roblox-pp-cli groups-2 list-search-2`** - Should only be used for direct lookups where a user is inputting a group name, shouldn't be used for search pages.
- **`roblox-pp-cli groups-2 list-search-3`** - Although there is no reason for this to require an authenticated user right now, in the future,
we will use coco to return different suggested groups based upon that user's request context
- **`roblox-pp-cli groups-2 update`** - Updates the group icon.

### groups-user

Manage groups user

- **`roblox-pp-cli groups-user create`** - Sets the authenticated user's primary group
- **`roblox-pp-cli groups-user delete`** - Removes the authenticated user's primary group
- **`roblox-pp-cli groups-user list`** - Gets groups that the authenticated user has requested to join

### groups-users

Manage groups users


### inventory

Manage inventory

- **`roblox-pp-cli inventory <assetId>`** - Give up an asset owned by the authenticated user.
Assets that are created by Roblox user or are limited edition are not eligible for deletion
and will return NotEligibleForDelete.

### inventory-assets

Manage inventory assets


### inventory-users

Manage inventory users


### inventory-users-2

Manage inventory users 2


### metadata

Manage metadata

- **`roblox-pp-cli metadata`** - List

### my

Manage my

- **`roblox-pp-cli my create`** - Create
- **`roblox-pp-cli my get`** - Get
- **`roblox-pp-cli my list`** - Get the number of friends a user has
- **`roblox-pp-cli my list-friends`** - Get all users that friend requests with targetUserId using exclusive start paging
- **`roblox-pp-cli my list-newfriendrequests`** - List newfriendrequests
- **`roblox-pp-cli my list-trustedfriends`** - Get the number of trusted friends a user has
- **`roblox-pp-cli my list-trustedfriends-2`** - Get all incoming trusted friend requests using exclusive start paging.

### outfits

Manage outfits


### packages

Manage packages


### places

Manage places

- **`roblox-pp-cli places`** - Fetches game icon URLs for a list of places. Ids that do not correspond to a valid place will be filtered out.

### presence

Manage presence

- **`roblox-pp-cli presence`** - Get user

### roles

Manage roles

- **`roblox-pp-cli roles`** - Gets the Roles by their ids.

### subcategories

Manage subcategories

- **`roblox-pp-cli subcategories`** - Lists Subcategory Names and their Ids.

### thumbnails-games

Manage thumbnails games

- **`roblox-pp-cli thumbnails-games list`** - Fetches game icon URLs for a list of universes' root places. Ids that do not correspond to a valid universe will be filtered out.
The ordering of the results is not guaranteed to be the same as the inputs. In order to correlated inputs with outputs please
use the 'targetId' of the objects in the result array.
- **`roblox-pp-cli thumbnails-games list-multiget`** - Fetch game thumbnail URLs for a list of universe IDs.

### thumbnails-users

Manage thumbnails users

- **`roblox-pp-cli thumbnails-users list`** - Get Avatar Full body shots for the given CSV of userIds
- **`roblox-pp-cli thumbnails-users list-avatar3d`** - Get Avatar 3d object for a user
- **`roblox-pp-cli thumbnails-users list-avatarbust`** - Get Avatar Busts for the given CSV of userIds
- **`roblox-pp-cli thumbnails-users list-avatarheadshot`** - Get Avatar Headshots for the given CSV of userIds
- **`roblox-pp-cli thumbnails-users list-outfit3d`** - Get 3d object for an outfit
- **`roblox-pp-cli thumbnails-users list-outfits`** - Get outfits for the given CSV of userOutfitIds

### topic

Manage topic

- **`roblox-pp-cli topic`** - Get topic given TopicRequestModel.

### universes

Manage universes


### user

Manage user

- **`roblox-pp-cli user create`** - Returns whether or not the current user is following each userId in a list of userIds
- **`roblox-pp-cli user list`** - Return the number of pending friend requests.
- **`roblox-pp-cli user list-trustedfriendrequests`** - Return the number of pending trusted friend requests.

### usernames

Manage usernames

- **`roblox-pp-cli usernames`** - This endpoint will also check previous usernames.
Does not require X-CSRF-Token protection because this is essentially a get request but as a POST to avoid URI limits.

### users

Manage users

- **`roblox-pp-cli users create`** - Does not require X-CSRF-Token protection because this is essentially a get request but as a POST to avoid URI limits.
- **`roblox-pp-cli users get`** - Gets detailed user information by id.
- **`roblox-pp-cli users list`** - Gets the minimal authenticated user.
- **`roblox-pp-cli users list-authenticated`** - Gets the age bracket of the authenticated user.
- **`roblox-pp-cli users list-authenticated-2`** - Gets the country code of the authenticated user.
- **`roblox-pp-cli users list-authenticated-3`** - Gets the (public) roles of the authenticated user, such as `"Soothsayer"` and `"BetaTester"`.
- **`roblox-pp-cli users list-search`** - Searches for users by keyword.


## Output Formats

```bash
# Human-readable table (default in terminal, JSON when piped)
roblox-pp-cli asset-thumbnail-animated --asset-id 42

# JSON for scripting and agents
roblox-pp-cli asset-thumbnail-animated --asset-id 42 --json

# Filter to specific fields
roblox-pp-cli asset-thumbnail-animated --asset-id 42 --json --select id,name,status

# Dry run — show the request without sending
roblox-pp-cli asset-thumbnail-animated --asset-id 42 --dry-run

# Agent mode — JSON + compact + no prompts in one flag
roblox-pp-cli asset-thumbnail-animated --asset-id 42 --agent
```

## Agent Usage

This CLI is designed for AI agent consumption:

- **Non-interactive** - never prompts, every input is a flag
- **Pipeable** - `--json` output to stdout, errors to stderr
- **Filterable** - `--select id,name` returns only fields you need
- **Previewable** - `--dry-run` shows the request without sending
- **Explicit retries** - add `--idempotent` to create retries and `--ignore-missing` to delete retries when a no-op success is acceptable
- **Confirmable** - `--yes` for explicit confirmation of destructive actions
- **Piped input** - write commands can accept structured input when their help lists `--stdin`
- **Offline-friendly** - sync/search commands can use the local SQLite store when available
- **Agent-safe by default** - no colors or formatting unless `--human-friendly` is set

Exit codes: `0` success, `2` usage error, `3` not found, `5` API error, `7` rate limited, `10` config error.

## Health Check

```bash
roblox-pp-cli doctor
```

Verifies configuration and connectivity to the API.

## Configuration

Config file: `~/.config/roblox-pp-cli/config.toml`

Static request headers can be configured under `headers`; per-command header overrides take precedence.

## Troubleshooting
**Not found errors (exit code 3)**
- Check the resource ID is correct
- Run the `list` command to see available items

---

Generated by [CLI Printing Press](https://github.com/mvanhorn/cli-printing-press)
