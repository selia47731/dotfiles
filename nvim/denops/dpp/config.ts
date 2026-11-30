import { BaseConfig, type ConfigReturn } from "jsr:@shougo/dpp-vim@~6.6.0/config";
import type { ContextBuilder } from "jsr:@shougo/dpp-vim@~6.6.0/types";
import type { Denops } from "jsr:@denops/std@~8.0.0";
import type { Plugin } from "jsr:@shougo/dpp-vim@~6.6.0/types";

type LazyMakeStateResult = {
  plugins: Plugin[];
  stateLines: string[];
};

export class Config extends BaseConfig {
  override async config(args: {
    denops: Denops;
    contextBuilder: ContextBuilder;
    dpp: any;
  }): Promise<ConfigReturn> {
    args.contextBuilder.setGlobal({
      protocols: ["git"],
    });

    const [context, options] = await args.contextBuilder.get(args.denops);

    const toml = await args.dpp.extAction(
      args.denops,
      context,
      options,
      "toml",
      "load",
      {
        path: "$HOME/.config/nvim/dpp.toml",
        options: {
          lazy: false,
        },
      },
    ) as { plugins?: Plugin[] } | undefined;

    const lazyResult = await args.dpp.extAction(
      args.denops,
      context,
      options,
      "lazy",
      "makeState",
      {
        plugins: toml?.plugins ?? [],
      },
    ) as LazyMakeStateResult | undefined;

    return {
      plugins: lazyResult?.plugins ?? [],
      stateLines: lazyResult?.stateLines ?? [],
    };
  }
}
