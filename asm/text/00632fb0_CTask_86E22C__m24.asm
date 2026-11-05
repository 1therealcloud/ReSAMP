.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN7CEntity17RegisterReferenceEPPS_:near
extern sub_5f85a0:near
extern unk_c09950:byte
public CTask_86E22C__m24
public loc_632ff9
.text segment byte public use32 'CODE'
CTask_86E22C__m24:
push esi
mov esi, ecx
push edi
mov edi, dword ptr [esp + 0Ch]
lea eax, [esi + 014h]
push eax
mov ecx, edi
mov dword ptr [eax], edi
call near ptr _ZN7CEntity17RegisterReferenceEPPS_
mov ecx, dword ptr [esi + 0Ch]
imul ecx, ecx, 02D4h
add ecx, offset unk_c09950
push edi
call near ptr sub_5f85a0
mov edi, eax
test edi, edi
je short loc_632ff9
mov dword ptr [esi + 018h], edi
mov eax, dword ptr [edi]
mov ecx, edi
call dword ptr [eax + 010h]
mov dword ptr [esi + 01Ch], eax
mov edx, dword ptr [edi]
mov ecx, edi
call dword ptr [edx + 4]
pop edi
pop esi
ret 4
loc_632ff9:
pop edi
mov dword ptr [esi + 018h], 0
mov dword ptr [esi + 01Ch], 0C8h
xor eax, eax
pop esi
ret 4
db 090h,090h
.text ends
end
