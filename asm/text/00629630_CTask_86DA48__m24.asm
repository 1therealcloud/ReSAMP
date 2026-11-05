.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN7CEntity17RegisterReferenceEPPS_:near
extern sub_5f7f40:near
extern sub_622320:near
extern sub_622450:near
public CTask_86DA48__m24
public loc_629651
public loc_629663
public loc_62967e
.text segment byte public use32 'CODE'
CTask_86DA48__m24:
push ebx
push esi
mov esi, ecx
mov eax, dword ptr [esi + 010h]
test eax, eax
push edi
lea edi, [esi + 010h]
jne short loc_62967e
mov ebx, dword ptr [esp + 010h]
push eax
push ebx
call near ptr sub_622450
test eax, eax
mov dword ptr [edi], eax
jne short loc_629663
push ebx
loc_629651:
push 0C8h
mov ecx, esi
call near ptr sub_622320
pop edi
pop esi
pop ebx
ret 4
loc_629663:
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
loc_62967e:
mov edi, dword ptr [esp + 010h]
push eax
push edi
call near ptr sub_5f7f40
add esp, 8
test al, al
push edi
jne short loc_629651
push 03E8h
mov ecx, esi
call near ptr sub_622320
pop edi
pop esi
pop ebx
ret 4
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
