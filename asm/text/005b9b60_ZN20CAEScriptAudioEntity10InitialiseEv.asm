.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
public _ZN20CAEScriptAudioEntity10InitialiseEv
public loc_5b9b9d
public loc_5b9ba0
.text segment byte public use32 'CODE'
_ZN20CAEScriptAudioEntity10InitialiseEv:
sub esp, 0Ch
push ebx
push ebp
push esi
push edi
mov dword ptr [esp + 010h], 0C47A0000h
mov esi, dword ptr [esp + 010h]
mov dword ptr [esp + 014h], 0C47A0000h
mov edx, dword ptr [esp + 014h]
mov dword ptr [esp + 018h], 0C47A0000h
mov edi, dword ptr [esp + 018h]
lea eax, [ecx + 0A8h]
or ebp, 0FFFFFFFFh
mov ecx, 4
xor ebx, ebx
jmp short loc_5b9ba0
loc_5b9b9d:
or ebp, 0FFFFFFFFh
loc_5b9ba0:
mov dword ptr [eax - 4], ebp
mov dword ptr [eax], ebp
mov dword ptr [eax + 4], ebp
lea ebp, [eax - 018h]
mov dword ptr [ebp], esi
mov dword ptr [eax - 0Ch], ebx
mov dword ptr [eax - 8], ebx
mov dword ptr [ebp + 4], edx
add eax, 020h
dec ecx
mov dword ptr [ebp + 8], edi
jne short loc_5b9b9d
pop edi
pop esi
pop ebp
pop ebx
add esp, 0Ch
ret
db 090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
