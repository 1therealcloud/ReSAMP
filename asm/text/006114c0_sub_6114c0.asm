.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _CSurfaceData__isSkateable:near
extern _ZN6CWorld19ProcessVerticalLineERK7CVectorfR9CColPointRP7CEntitybbbbbbP15CStoredCollPoly:near
extern g_surfaceInfos:byte
extern unk_858ca0:byte
public sub_6114c0
public loc_61153c
.text segment byte public use32 'CODE'
sub_6114c0:
sub esp, 03Ch
mov eax, dword ptr [esp + 040h]
fld dword ptr [eax + 4]
mov ecx, dword ptr [eax]
push 0
push 0
push 0
push 0
push 0
fstp dword ptr [esp + 01Ch]
fld dword ptr [eax + 8]
push 0
fadd dword ptr ds:[unk_858ca0]
push 1
lea edx, [esp + 01Ch]
push edx
mov dword ptr [esp + 024h], ecx
fstp dword ptr [esp + 02Ch]
fld dword ptr [eax + 8]
lea ecx, [esp + 030h]
fsub dword ptr ds:[unk_858ca0]
push ecx
push ecx
lea edx, [esp + 02Ch]
fstp dword ptr [esp]
push edx
mov dword ptr [esp + 02Ch], 0
call near ptr _ZN6CWorld19ProcessVerticalLineERK7CVectorfR9CColPointRP7CEntitybbbbbbP15CStoredCollPoly
mov eax, dword ptr [esp + 02Ch]
add esp, 02Ch
test eax, eax
je short loc_61153c
movzx eax, byte ptr [esp + 033h]
push eax
mov ecx, offset g_surfaceInfos
call near ptr _CSurfaceData__isSkateable
test al, al
setne al
add esp, 03Ch
ret
loc_61153c:
xor al, al
add esp, 03Ch
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
