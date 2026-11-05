.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern unk_c925a4:byte
public _RwCameraForAllSectorsInFrustum
public loc_751680
public loc_751697
public loc_75169e
.text segment byte public use32 'CODE'
_RwCameraForAllSectorsInFrustum:
mov eax, dword ptr ds:[unk_c925a4]
mov ecx, dword ptr [esp + 4]
push ebx
push ebp
push esi
mov esi, dword ptr [eax + ecx*1]
push edi
mov edi, dword ptr [eax + ecx*1 + 8]
test edi, edi
je short loc_751697
mov ebx, dword ptr [esp + 01Ch]
mov ebp, dword ptr [esp + 018h]
loc_751680:
mov eax, dword ptr [esi]
push ebx
push eax
call ebp
add esp, 8
test eax, eax
je short loc_75169e
add esi, 4
dec edi
jne short loc_751680
mov ecx, dword ptr [esp + 014h]
loc_751697:
pop edi
pop esi
pop ebp
mov eax, ecx
pop ebx
ret
loc_75169e:
mov eax, dword ptr [esp + 014h]
pop edi
pop esi
pop ebp
pop ebx
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
