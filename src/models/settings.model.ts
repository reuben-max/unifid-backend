import Model from "../helpers/model";

class Settings extends Model {

    constructor() {
        super('share_packs');
    }

    // Create a new share pack
    async createSharePack(data: any) {
        const { company_id, pack_name, pack_type, documents } = data;
        const pack_id = "PK" + this.getRandomString()

        const newSharePack = {
            pack_id,
            company_id,
            pack_name,
            pack_type,
            documents: JSON.stringify(documents)
        };
        try {
            const result = await this.insertData('share_packs', newSharePack);
            if (result === false) {
                return this.makeResponse(203, "Saving share pack failed");
            }
            return this.makeResponse(100, "Share pack created successfully");
        } catch (error) {
            console.error("Error creating share pack:", error);
            return this.makeResponse(203, "Error creating share pack");
        }
    }

    // Read a share pack by ID
    async getSharePack(pack_id: string) {
        try {
            const result: any = await this.callQuery(`SELECT * FROM share_packs WHERE pack_id='${pack_id}'`);
            if (result.length > 0) {
                result[0].documents = JSON.parse(result[0].documents);
                return this.makeResponse(100, "Success", result[0]);
            } else {
                return this.makeResponse(404, "Share pack not found");
            }
        } catch (error) {
            console.error("Error fetching share pack:", error);
            return this.makeResponse(203, "Error fetching share pack");
        }
    }

    // Update a share pack by ID
    async updateSharePack(data: any) {
        const { pack_id } = data;
        try {
            const result = await this.updateData('share_packs', `pack_id='${pack_id}'`, {
                pack_name: data.pack_name,
                pack_type: data.pack_type,
                documents: JSON.stringify(data.documents)
            });
            if (result === false) {
                return this.makeResponse(203, "Updating share pack failed");
            }
            return this.makeResponse(100, "Share pack updated successfully");
        } catch (error) {
            console.error("Error updating share pack:", error);
            return this.makeResponse(203, "Error updating share pack");
        }
    }

    // Delete a share pack by ID
    async deleteSharePack(pack_id: string) {
        try {
            const result = await this.callQuery(`DELETE FROM share_packs WHERE pack_id='${pack_id}'`);
            if (result === false) {
                return this.makeResponse(203, "Deleting share pack failed");
            }
            return this.makeResponse(100, "Share pack deleted successfully");
        } catch (error) {
            console.error("Error deleting share pack:", error);
            return this.makeResponse(203, "Error deleting share pack");
        }
    }

    // List all share packs for a company
    async listSharePacks(pack_type: string, company_id: string) {
        try {
            const result: any = await this.callQuery(`SELECT * FROM share_packs WHERE company_id='${company_id}' AND pack_type='${pack_type}'`);
            result.forEach((pack: any) => {
                pack.documents = JSON.parse(pack.documents);
            });
            return this.makeResponse(100, "Success", result);
        } catch (error) {
            console.error("Error fetching share packs:", error);
            return this.makeResponse(203, "Error fetching share packs");
        }
    }
}

export default Settings;
