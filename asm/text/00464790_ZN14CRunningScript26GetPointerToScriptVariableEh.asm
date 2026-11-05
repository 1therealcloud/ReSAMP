.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN11CTheScripts11ScriptSpaceE:byte
extern _ZN11CTheScripts31LocalVariablesForCurrentMissionE:byte
extern _ZN14CRunningScript20ReadArrayInformationEiPtPi:near
extern _ZN14CRunningScript29GetPointerToLocalArrayElementEjth:near
public _ZN14CRunningScript26GetPointerToScriptVariableEh
public loc_4647bb
public loc_4647d6
public loc_4647fd
public loc_464808
public loc_464838
public loc_464854
public loc_46486b
public loc_464885
public loc_46488e
public loc_464890
public loc_4648a7
public loc_4648b0
public loc_4648c4
.text segment byte public use32 'CODE'
_ZN14CRunningScript26GetPointerToScriptVariableEh:
mov eax, dword ptr [ecx + 014h]
sub esp, 8
inc eax
push ebx
mov bl, byte ptr [eax - 1]
mov dword ptr [ecx + 014h], eax
movsx eax, bl
add eax, -2
cmp eax, 011h
db 0Fh,087h,0FAh,00h,00h,00h ; ja 0x4648a7
db 0Fh,0B6h,080h ; movzx eax, byte ptr [eax + 0x4648c4]
dd offset loc_4648c4
db 0FFh,024h,085h ; jmp dword ptr [eax*4 + 0x4648b0]
dd offset loc_4648b0
loc_4647bb:
mov eax, dword ptr [ecx + 014h]
mov dx, word ptr [eax]
add eax, 2
mov dword ptr [ecx + 014h], eax
movzx eax, dx
add eax, offset _ZN11CTheScripts11ScriptSpaceE
pop ebx
add esp, 8
ret 4
loc_4647d6:
mov eax, dword ptr [ecx + 014h]
mov dx, word ptr [eax]
add eax, 2
mov dword ptr [ecx + 014h], eax
movzx eax, dx
mov dl, byte ptr [ecx + 0DCh]
test dl, dl
je short loc_4647fd
lea eax, [eax*4 + _ZN11CTheScripts31LocalVariablesForCurrentMissionE]
pop ebx
add esp, 8
ret 4
loc_4647fd:
lea eax, [ecx + eax*4 + 03Ch]
pop ebx
add esp, 8
ret 4
loc_464808:
lea edx, [esp + 8]
push edx
lea eax, [esp + 8]
push eax
push 1
call near ptr _ZN14CRunningScript20ReadArrayInformationEiPtPi
cmp bl, 012h
jne short loc_464838
mov ecx, dword ptr [esp + 8]
movzx edx, word ptr [esp + 4]
shl ecx, 4
lea eax, [ecx + edx*1 + _ZN11CTheScripts11ScriptSpaceE]
pop ebx
add esp, 8
ret 4
loc_464838:
cmp bl, 0Ch
jne short loc_464854
movzx eax, word ptr [esp + 4]
mov ecx, dword ptr [esp + 8]
lea eax, [eax + ecx*8 + _ZN11CTheScripts11ScriptSpaceE]
pop ebx
add esp, 8
ret 4
loc_464854:
movzx edx, word ptr [esp + 4]
mov eax, dword ptr [esp + 8]
lea eax, [edx + eax*4 + _ZN11CTheScripts11ScriptSpaceE]
pop ebx
add esp, 8
ret 4
loc_46486b:
lea edx, [esp + 8]
push edx
lea eax, [esp + 8]
push eax
push 1
call near ptr _ZN14CRunningScript20ReadArrayInformationEiPtPi
cmp bl, 013h
jne short loc_464885
push 4
jmp short loc_464890
loc_464885:
cmp bl, 0Dh
jne short loc_46488e
push 2
jmp short loc_464890
loc_46488e:
push 1
loc_464890:
mov edx, dword ptr [esp + 0Ch]
movzx eax, word ptr [esp + 8]
push edx
push eax
call near ptr _ZN14CRunningScript29GetPointerToLocalArrayElementEjth
pop ebx
add esp, 8
ret 4
loc_4648a7:
xor eax, eax
pop ebx
add esp, 8
ret 4
loc_4648b0:
dd offset loc_4647bb
dd offset loc_4647d6
dd offset loc_464808
dd offset loc_46486b
dd offset loc_4648a7
loc_4648c4:
db 00h,01h,04h,04h,04h,02h,03h,04h,00h,01h,02h,03h,04h,04h,00h,01h
db 02h,03h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
