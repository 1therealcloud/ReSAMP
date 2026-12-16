// cleo's IntOperations plugin: integer bit operations (0B10-0B1D)
#include "Cleo.h"

#include <stdint.h>

// x86's shifts take the count's low five bits, which the plugin's compiled shifts did
#define SHIFT_MASK 31

static int32 Mod(int32 a, int32 b)
{
    // a division by zero faulted the plugin
    if (b == 0 || (a == INT32_MIN && b == -1))
        return 0;
    return a % b;
}

// 0B10=3,%3d% = %1d% AND %2d%
static int8 CmdAnd(CRunningScript* pScript)
{
    pScript->CollectParameters(2);
    CleoWriteInt(pScript, ScriptParams[0] & ScriptParams[1]);
    return 0;
}

// 0B11=3,%3d% = %1d% OR %2d%
static int8 CmdOr(CRunningScript* pScript)
{
    pScript->CollectParameters(2);
    CleoWriteInt(pScript, ScriptParams[0] | ScriptParams[1]);
    return 0;
}

// 0B12=3,%3d% = %1d% XOR %2d%
static int8 CmdXor(CRunningScript* pScript)
{
    pScript->CollectParameters(2);
    CleoWriteInt(pScript, ScriptParams[0] ^ ScriptParams[1]);
    return 0;
}

// 0B13=2,%2d% = NOT %1d%
static int8 CmdNot(CRunningScript* pScript)
{
    CleoWriteInt(pScript, ~CleoReadInt(pScript));
    return 0;
}

// 0B14=3,%3d% = %1d% MOD %2d%
static int8 CmdMod(CRunningScript* pScript)
{
    pScript->CollectParameters(2);
    CleoWriteInt(pScript, Mod(ScriptParams[0], ScriptParams[1]));
    return 0;
}

// 0B15=3,%3d% = %1d% SHR %2d%
static int8 CmdShr(CRunningScript* pScript)
{
    pScript->CollectParameters(2);
    CleoWriteInt(pScript, ScriptParams[0] >> (ScriptParams[1] & SHIFT_MASK));
    return 0;
}

// 0B16=3,%3d% = %1d% SHL %2d%
static int8 CmdShl(CRunningScript* pScript)
{
    pScript->CollectParameters(2);
    CleoWriteInt(pScript, (int32)((uint32)ScriptParams[0] << (ScriptParams[1] & SHIFT_MASK)));
    return 0;
}

// the compound ones: the first argument is the variable, a literal there changes nothing

static int32* ReadOperand(CRunningScript* pScript)
{
    return (int32*)CleoGetVariable(pScript, NULL);
}

// 0B17=2,%1d% &= %2d%
static int8 CmdAndAssign(CRunningScript* pScript)
{
    int32* pVariable = ReadOperand(pScript);
    int32 value = CleoReadInt(pScript);
    if (pVariable)
        *pVariable &= value;
    return 0;
}

// 0B18=2,%1d% |= %2d%
static int8 CmdOrAssign(CRunningScript* pScript)
{
    int32* pVariable = ReadOperand(pScript);
    int32 value = CleoReadInt(pScript);
    if (pVariable)
        *pVariable |= value;
    return 0;
}

// 0B19=2,%1d% ^= %2d%
static int8 CmdXorAssign(CRunningScript* pScript)
{
    int32* pVariable = ReadOperand(pScript);
    int32 value = CleoReadInt(pScript);
    if (pVariable)
        *pVariable ^= value;
    return 0;
}

// 0B1A=1,~%1d%
static int8 CmdNotAssign(CRunningScript* pScript)
{
    int32* pVariable = ReadOperand(pScript);
    if (pVariable)
        *pVariable = ~*pVariable;
    return 0;
}

// 0B1B=2,%1d% %= %2d%
static int8 CmdModAssign(CRunningScript* pScript)
{
    int32* pVariable = ReadOperand(pScript);
    int32 value = CleoReadInt(pScript);
    if (pVariable)
        *pVariable = Mod(*pVariable, value);
    return 0;
}

// 0B1C=2,%1d% >>= %2d%
static int8 CmdShrAssign(CRunningScript* pScript)
{
    int32* pVariable = ReadOperand(pScript);
    int32 value = CleoReadInt(pScript);
    if (pVariable)
        *pVariable >>= value & SHIFT_MASK;
    return 0;
}

// 0B1D=2,%1d% <<= %2d%
static int8 CmdShlAssign(CRunningScript* pScript)
{
    int32* pVariable = ReadOperand(pScript);
    int32 value = CleoReadInt(pScript);
    if (pVariable)
        *pVariable = (int32)((uint32)*pVariable << (value & SHIFT_MASK));
    return 0;
}

void RegisterIntOperationsCommands()
{
    CleoRegisterCommand(0x0B10, CmdAnd);
    CleoRegisterCommand(0x0B11, CmdOr);
    CleoRegisterCommand(0x0B12, CmdXor);
    CleoRegisterCommand(0x0B13, CmdNot);
    CleoRegisterCommand(0x0B14, CmdMod);
    CleoRegisterCommand(0x0B15, CmdShr);
    CleoRegisterCommand(0x0B16, CmdShl);
    CleoRegisterCommand(0x0B17, CmdAndAssign);
    CleoRegisterCommand(0x0B18, CmdOrAssign);
    CleoRegisterCommand(0x0B19, CmdXorAssign);
    CleoRegisterCommand(0x0B1A, CmdNotAssign);
    CleoRegisterCommand(0x0B1B, CmdModAssign);
    CleoRegisterCommand(0x0B1C, CmdShrAssign);
    CleoRegisterCommand(0x0B1D, CmdShlAssign);
}
