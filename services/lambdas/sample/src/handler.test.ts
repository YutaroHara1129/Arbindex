import { handler } from "./handler";

describe("sample handler", () => {
  it("returns default message when message is missing", async () => {
    const result = await handler({});
    expect(result.statusCode).toBe(200);
    expect(JSON.parse(result.body)).toEqual({
      ok: true,
      message: "Hello, World!",
    });
  });

  it("returns provided message when present", async () => {
    const result = await handler({ message: "Hello from test" });
    expect(result.statusCode).toBe(200);
    expect(JSON.parse(result.body)).toEqual({
      ok: true,
      message: "Hello from test",
    });
  });
});
