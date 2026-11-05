.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern unk_c3f050:byte
extern unk_c3f0d4:byte
extern unk_c3f6e0:byte
extern unk_c3f860:byte
public _ZN12CPointLights4InitEv
public loc_6ffb86
.text segment byte public use32 'CODE'
_ZN12CPointLights4InitEv:
sub esp, 0Ch
push esi
push edi
xor eax, eax
mov ecx, 020h
mov edi, offset unk_c3f050
rep stosd
mov dword ptr [esp + 8], 0
mov ecx, dword ptr [esp + 8]
mov dword ptr [esp + 0Ch], 0
mov eax, dword ptr [esp + 0Ch]
mov dword ptr [esp + 010h], 0
mov esi, dword ptr [esp + 010h]
mov dword ptr ds:[unk_c3f0d4], 0
mov edx, offset unk_c3f6e0
loc_6ffb86:
mov edi, edx
mov dword ptr [edi], ecx
add edx, 0Ch
cmp edx, offset unk_c3f860
mov dword ptr [edi + 4], eax
mov dword ptr [edi + 8], esi
jl short loc_6ffb86
pop edi
pop esi
add esp, 0Ch
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
