.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN7CEntity17RegisterReferenceEPPS_:near
extern _ZN7CEntity19CleanUpOldReferenceEPPS_:near
extern sub_622320:near
extern sub_622450:near
public CTask_86DA48__m20
public loc_62958b
public loc_6295d0
public loc_6295eb
public loc_629602
public loc_629619
.text segment byte public use32 'CODE'
CTask_86DA48__m20:
push ebx
push esi
mov esi, ecx
mov ecx, dword ptr [esi + 010h]
test ecx, ecx
push edi
lea edi, [esi + 010h]
je short loc_62958b
push edi
call near ptr _ZN7CEntity19CleanUpOldReferenceEPPS_
mov dword ptr [edi], 0
loc_62958b:
mov ecx, dword ptr [esi + 8]
mov eax, dword ptr [ecx]
xor ebx, ebx
call dword ptr [eax + 010h]
cmp eax, 0C8h
je short loc_629602
cmp eax, 01A6h
je short loc_6295eb
cmp eax, 03E8h
jne short loc_629619
push ebx
mov ebx, dword ptr [esp + 014h]
push ebx
mov ecx, esi
call near ptr sub_622450
test eax, eax
mov dword ptr [edi], eax
jne short loc_6295d0
push ebx
push 01A6h
mov ecx, esi
call near ptr sub_622320
pop edi
pop esi
pop ebx
ret 4
loc_6295d0:
push edi
mov ecx, eax
call near ptr _ZN7CEntity17RegisterReferenceEPPS_
push ebx
push 03E8h
mov ecx, esi
call near ptr sub_622320
pop edi
pop esi
pop ebx
ret 4
loc_6295eb:
mov ecx, dword ptr [esp + 010h]
push ecx
push 0516h
mov ecx, esi
call near ptr sub_622320
pop edi
pop esi
pop ebx
ret 4
loc_629602:
mov edx, dword ptr [esp + 010h]
push edx
push 0516h
mov ecx, esi
call near ptr sub_622320
pop edi
pop esi
pop ebx
ret 4
loc_629619:
pop edi
pop esi
mov eax, ebx
pop ebx
ret 4
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
