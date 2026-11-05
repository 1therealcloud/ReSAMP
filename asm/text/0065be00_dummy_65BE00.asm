.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern dummy_669D50:near
public dummy_65BE00
public loc_65be2e
.text segment byte public use32 'CODE'
dummy_65BE00:
mov eax, dword ptr [esp + 4]
push esi
push edi
mov edi, ecx
mov ecx, dword ptr [eax + 047Ch]
mov esi, dword ptr [ecx + 014h]
test esi, esi
je short loc_65be2e
mov edx, dword ptr [esi]
mov ecx, esi
call dword ptr [edx + 010h]
cmp eax, 0390h
jne short loc_65be2e
mov eax, dword ptr [edi + 8]
push eax
mov ecx, esi
call near ptr dummy_669D50
loc_65be2e:
pop edi
pop esi
ret 4
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
