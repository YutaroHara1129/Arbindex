type LambdaEvent = {
  message?: string;
};

export const handler = async (event: LambdaEvent) => {
  console.log("sample lambda invoked", { event });

  return {
    statusCode: 200,
    body: JSON.stringify({
      ok: true,
      message: event?.message ?? "Hello, World!",
    }),
  };
};
