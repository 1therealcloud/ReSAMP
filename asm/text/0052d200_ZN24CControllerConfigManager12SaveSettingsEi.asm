.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN8CFileMgr5WriteEiPci:near
extern unk_b70d08:byte
public _ZN24CControllerConfigManager12SaveSettingsEi
public loc_52d210
public loc_52d218
public loc_52d254
.text segment byte public use32 'CODE'
_ZN24CControllerConfigManager12SaveSettingsEi:
push esi
mov esi, dword ptr [esp + 8]
test esi, esi
je short loc_52d254
push edi
xor edi, edi
db 08Dh,064h,024h,00h ; lea esp, [esp]
loc_52d210:
mov dword ptr [esp + 0Ch], 0
loc_52d218:
push 4
lea eax, [esp + 010h]
push eax
push esi
call near ptr _ZN8CFileMgr5WriteEiPci
mov ecx, dword ptr [esp + 018h]
lea edx, [edi + ecx*4]
push 8
lea eax, [edx*8 + unk_b70d08]
push eax
push esi
call near ptr _ZN8CFileMgr5WriteEiPci
mov eax, dword ptr [esp + 024h]
add esp, 018h
inc eax
cmp eax, 03Bh
mov dword ptr [esp + 0Ch], eax
jl short loc_52d218
inc edi
cmp edi, 4
jl short loc_52d210
pop edi
loc_52d254:
pop esi
ret 4
db 090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
