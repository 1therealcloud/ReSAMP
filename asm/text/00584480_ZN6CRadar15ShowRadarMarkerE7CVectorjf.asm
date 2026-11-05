.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN11CTheScripts17ScriptDebugLine3DEffffffjj:near
extern unk_858b8c:byte
extern unk_859994:byte
extern unk_b6f99c:byte
extern unk_b6f9a0:byte
extern unk_b6f9a4:byte
extern unk_b6f9bc:byte
extern unk_b6f9c0:byte
extern unk_b6f9c4:byte
public _ZN6CRadar15ShowRadarMarkerE7CVectorjf
.text segment byte public use32 'CODE'
_ZN6CRadar15ShowRadarMarkerE7CVectorjf:
sub esp, 028h
fld dword ptr [esp + 03Ch]
push esi
fmul dword ptr ds:[unk_859994]
mov esi, dword ptr [esp + 03Ch]
push esi
push esi
fst dword ptr [esp + 0Ch]
fld dword ptr ds:[unk_b6f9bc]
fmul st(0), st(1)
fld st(1)
fmul dword ptr ds:[unk_b6f9c0]
fstp dword ptr [esp + 014h]
fxch st(1)
fmul dword ptr ds:[unk_b6f9c4]
fstp dword ptr [esp + 018h]
fld dword ptr [esp + 038h]
fadd st(0), st(1)
fstp dword ptr [esp + 01Ch]
fstp st(0)
fld dword ptr [esp + 03Ch]
fadd dword ptr [esp + 014h]
fstp dword ptr [esp + 020h]
fld dword ptr [esp + 040h]
fadd dword ptr [esp + 018h]
fstp dword ptr [esp + 024h]
fld dword ptr [esp + 048h]
fmul dword ptr ds:[unk_858b8c]
fst dword ptr [esp + 048h]
fld dword ptr ds:[unk_b6f9bc]
fmul st(0), st(1)
fld st(1)
fmul dword ptr ds:[unk_b6f9c0]
fstp dword ptr [esp + 02Ch]
fxch st(1)
fmul dword ptr ds:[unk_b6f9c4]
fstp dword ptr [esp + 030h]
fadd dword ptr [esp + 038h]
fstp dword ptr [esp + 010h]
mov edx, dword ptr [esp + 010h]
fld dword ptr [esp + 02Ch]
fadd dword ptr [esp + 03Ch]
fstp dword ptr [esp + 014h]
fld dword ptr [esp + 030h]
mov ecx, dword ptr [esp + 014h]
fadd dword ptr [esp + 040h]
fstp dword ptr [esp + 018h]
mov eax, dword ptr [esp + 018h]
push eax
mov eax, dword ptr [esp + 028h]
push ecx
mov ecx, dword ptr [esp + 028h]
push edx
mov edx, dword ptr [esp + 028h]
push eax
push ecx
push edx
call near ptr _ZN11CTheScripts17ScriptDebugLine3DEffffffjj
fld dword ptr [esp + 024h]
fld dword ptr ds:[unk_b6f9bc]
fmul st(0), st(1)
fld st(1)
fmul dword ptr ds:[unk_b6f9c0]
fstp dword ptr [esp + 044h]
fxch st(1)
fmul dword ptr ds:[unk_b6f9c4]
fstp dword ptr [esp + 048h]
fld dword ptr [esp + 050h]
fsub st(0), st(1)
fstp dword ptr [esp + 028h]
fstp st(0)
fld dword ptr [esp + 054h]
fsub dword ptr [esp + 044h]
push esi
push esi
fstp dword ptr [esp + 034h]
fld dword ptr [esp + 060h]
fsub dword ptr [esp + 050h]
fstp dword ptr [esp + 038h]
fld dword ptr [esp + 068h]
fld dword ptr ds:[unk_b6f9bc]
fmul st(0), st(1)
fld st(1)
fmul dword ptr ds:[unk_b6f9c0]
fstp dword ptr [esp + 04Ch]
fxch st(1)
fmul dword ptr ds:[unk_b6f9c4]
fstp dword ptr [esp + 050h]
fld dword ptr [esp + 058h]
fsub st(0), st(1)
fstp dword ptr [esp + 03Ch]
mov edx, dword ptr [esp + 03Ch]
fstp st(0)
fld dword ptr [esp + 05Ch]
fsub dword ptr [esp + 04Ch]
fstp dword ptr [esp + 040h]
fld dword ptr [esp + 060h]
mov ecx, dword ptr [esp + 040h]
fsub dword ptr [esp + 050h]
fstp dword ptr [esp + 044h]
mov eax, dword ptr [esp + 044h]
push eax
mov eax, dword ptr [esp + 03Ch]
push ecx
mov ecx, dword ptr [esp + 03Ch]
push edx
mov edx, dword ptr [esp + 03Ch]
push eax
push ecx
push edx
call near ptr _ZN11CTheScripts17ScriptDebugLine3DEffffffjj
fld dword ptr [esp + 044h]
fld dword ptr ds:[unk_b6f99c]
add esp, 040h
fmul st(0), st(1)
fld st(1)
fmul dword ptr ds:[unk_b6f9a0]
fstp dword ptr [esp + 024h]
fxch st(1)
fmul dword ptr ds:[unk_b6f9a4]
fstp dword ptr [esp + 028h]
fadd dword ptr [esp + 030h]
fstp dword ptr [esp + 8]
fld dword ptr [esp + 024h]
fadd dword ptr [esp + 034h]
fstp dword ptr [esp + 0Ch]
fld dword ptr [esp + 028h]
fadd dword ptr [esp + 038h]
fstp dword ptr [esp + 010h]
fld dword ptr [esp + 040h]
fld dword ptr ds:[unk_b6f99c]
fmul st(0), st(1)
fld st(1)
fmul dword ptr ds:[unk_b6f9a0]
fstp dword ptr [esp + 024h]
fxch st(1)
fmul dword ptr ds:[unk_b6f9a4]
fstp dword ptr [esp + 028h]
fadd dword ptr [esp + 030h]
fstp dword ptr [esp + 014h]
fld dword ptr [esp + 024h]
fadd dword ptr [esp + 034h]
mov edx, dword ptr [esp + 014h]
push esi
push esi
fstp dword ptr [esp + 020h]
fld dword ptr [esp + 030h]
mov ecx, dword ptr [esp + 020h]
fadd dword ptr [esp + 040h]
fstp dword ptr [esp + 024h]
mov eax, dword ptr [esp + 024h]
push eax
mov eax, dword ptr [esp + 01Ch]
push ecx
mov ecx, dword ptr [esp + 01Ch]
push edx
mov edx, dword ptr [esp + 01Ch]
push eax
push ecx
push edx
call near ptr _ZN11CTheScripts17ScriptDebugLine3DEffffffjj
fld dword ptr [esp + 024h]
fld dword ptr ds:[unk_b6f99c]
push esi
fmul st(0), st(1)
push esi
fld st(1)
fmul dword ptr ds:[unk_b6f9a0]
fstp dword ptr [esp + 04Ch]
fxch st(1)
fmul dword ptr ds:[unk_b6f9a4]
fstp dword ptr [esp + 050h]
fld dword ptr [esp + 058h]
fsub st(0), st(1)
fstp dword ptr [esp + 030h]
fstp st(0)
fld dword ptr [esp + 05Ch]
fsub dword ptr [esp + 04Ch]
fstp dword ptr [esp + 034h]
fld dword ptr [esp + 060h]
fsub dword ptr [esp + 050h]
fstp dword ptr [esp + 038h]
fld dword ptr [esp + 068h]
fld dword ptr ds:[unk_b6f99c]
fmul st(0), st(1)
fld st(1)
fmul dword ptr ds:[unk_b6f9a0]
fstp dword ptr [esp + 04Ch]
fxch st(1)
fmul dword ptr ds:[unk_b6f9a4]
fstp dword ptr [esp + 050h]
fld dword ptr [esp + 058h]
fsub st(0), st(1)
fstp dword ptr [esp + 03Ch]
mov edx, dword ptr [esp + 03Ch]
fstp st(0)
fld dword ptr [esp + 05Ch]
fsub dword ptr [esp + 04Ch]
fstp dword ptr [esp + 040h]
fld dword ptr [esp + 060h]
mov ecx, dword ptr [esp + 040h]
fsub dword ptr [esp + 050h]
fstp dword ptr [esp + 044h]
mov eax, dword ptr [esp + 044h]
push eax
mov eax, dword ptr [esp + 03Ch]
push ecx
mov ecx, dword ptr [esp + 03Ch]
push edx
mov edx, dword ptr [esp + 03Ch]
push eax
push ecx
push edx
call near ptr _ZN11CTheScripts17ScriptDebugLine3DEffffffjj
add esp, 040h
pop esi
add esp, 028h
ret
db 090h
.text ends
end
