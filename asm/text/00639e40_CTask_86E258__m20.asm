.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN7CEntity19CleanUpOldReferenceEPPS_:near
extern sub_638d30:near
extern sub_6f9f60:near
extern unk_c39fe0:byte
public CTask_86E258__m20
public loc_639ea0
public loc_639eb6
public loc_639ebf
public loc_639ed3
public loc_639ee7
public loc_639f01
public loc_639f10
public loc_639f16
public loc_639f26
public loc_639f35
public loc_639f3e
public loc_639f55
public loc_639f61
.text segment byte public use32 'CODE'
CTask_86E258__m20:
push ebp
push esi
mov esi, ecx
mov ecx, dword ptr [esi + 8]
mov eax, dword ptr [ecx]
xor ebp, ebp
call dword ptr [eax + 010h]
sub eax, 0F7h
je near ptr loc_639ee7
dec eax
je short loc_639eb6
dec eax
jne near ptr loc_639f61
mov ecx, dword ptr [esi + 020h]
mov eax, dword ptr [esi + 010h]
inc ecx
test eax, eax
mov dword ptr [esi + 020h], ecx
jne short loc_639ea0
mov ecx, dword ptr [esi + 0Ch]
mov eax, dword ptr [ecx + 4]
push eax
call near ptr sub_6f9f60
mov cl, byte ptr [eax + unk_c39fe0]
add esp, 4
test cl, cl
mov ecx, esi
jne short loc_639ebf
mov eax, dword ptr [esp + 0Ch]
push eax
push 0516h
call near ptr sub_638d30
pop esi
pop ebp
ret 4
loc_639ea0:
mov ecx, dword ptr [esp + 0Ch]
push ecx
push 0F8h
mov ecx, esi
call near ptr sub_638d30
pop esi
pop ebp
ret 4
loc_639eb6:
mov eax, dword ptr [esi + 010h]
test eax, eax
mov ecx, esi
jne short loc_639ed3
loc_639ebf:
mov edx, dword ptr [esp + 0Ch]
push edx
push 0F9h
call near ptr sub_638d30
pop esi
pop ebp
ret 4
loc_639ed3:
mov eax, dword ptr [esp + 0Ch]
push eax
push 0F7h
call near ptr sub_638d30
pop esi
pop ebp
ret 4
loc_639ee7:
mov al, byte ptr [esi + 014h]
test al, al
je short loc_639f10
mov ecx, dword ptr [esi + 01Ch]
add ecx, 5
and ecx, 080000003h
jns short loc_639f01
dec ecx
or ecx, 0FFFFFFFCh
inc ecx
loc_639f01:
test al, al
mov dword ptr [esi + 01Ch], ecx
je short loc_639f10
mov edx, dword ptr [esi + 018h]
mov eax, dword ptr [edx + 0Ch]
jmp short loc_639f16
loc_639f10:
mov eax, dword ptr [esi + 018h]
mov eax, dword ptr [eax + 01Ch]
loc_639f16:
test eax, eax
jne short loc_639f26
mov ecx, dword ptr [esp + 0Ch]
push ecx
push 0516h
jmp short loc_639f35
loc_639f26:
cmp eax, 1
jne short loc_639f3e
mov edx, dword ptr [esp + 0Ch]
push edx
push 0F9h
loc_639f35:
mov ecx, esi
call near ptr sub_638d30
mov ebp, eax
loc_639f3e:
mov ecx, dword ptr [esi + 010h]
test ecx, ecx
push edi
lea edi, [esi + 010h]
je short loc_639f55
push edi
call near ptr _ZN7CEntity19CleanUpOldReferenceEPPS_
mov dword ptr [edi], 0
loc_639f55:
mov byte ptr [esi + 014h], 0
mov dword ptr [esi + 018h], 0
pop edi
loc_639f61:
pop esi
mov eax, ebp
pop ebp
ret 4
db 090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
