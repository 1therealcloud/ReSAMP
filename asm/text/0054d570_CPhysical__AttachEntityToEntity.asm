.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN7CEntity17RegisterReferenceEPPS_:near
extern sub_546ff0:near
public CPhysical__AttachEntityToEntity
public loc_54d583
public loc_54d5c8
public loc_54d5cb
public loc_54d5e7
public loc_54d601
public loc_54d63d
public loc_54d679
.text segment byte public use32 'CODE'
CPhysical__AttachEntityToEntity:
push ebp
mov ebp, dword ptr [esp + 8]
test ebp, ebp
push esi
mov esi, ecx
jne short loc_54d583
pop esi
xor eax, eax
pop ebp
ret 01Ch
loc_54d583:
push ebx
push edi
lea edi, [esi + 0FCh]
push edi
mov ecx, ebp
mov dword ptr [edi], ebp
call near ptr _ZN7CEntity17RegisterReferenceEPPS_
mov ecx, dword ptr [esp + 018h]
mov edx, dword ptr [esp + 01Ch]
lea eax, [esi + 0100h]
mov dword ptr [eax], ecx
mov ecx, dword ptr [esp + 020h]
mov dword ptr [eax + 4], edx
mov dword ptr [eax + 8], ecx
mov eax, dword ptr [esi + 040h]
mov ecx, eax
shr ecx, 6
and ecx, 1
je short loc_54d5e7
mov edx, dword ptr [esi + 014h]
test edx, edx
je short loc_54d5c8
add edx, 030h
jmp short loc_54d5cb
loc_54d5c8:
lea edx, [esi + 4]
loc_54d5cb:
mov ebp, dword ptr [edx]
lea ebx, [esi + 010Ch]
mov dword ptr [ebx], ebp
mov ebp, dword ptr [edx + 4]
mov dword ptr [ebx + 4], ebp
mov edx, dword ptr [edx + 8]
mov ebp, dword ptr [esp + 014h]
mov dword ptr [ebx + 8], edx
jmp short loc_54d601
loc_54d5e7:
mov ebx, dword ptr [esp + 024h]
lea edx, [esi + 010Ch]
mov dword ptr [edx], ebx
mov ebx, dword ptr [esp + 028h]
mov dword ptr [edx + 4], ebx
mov ebx, dword ptr [esp + 02Ch]
mov dword ptr [edx + 8], ebx
loc_54d601:
mov edx, dword ptr [edi]
xor ebx, ebx
test al, 4
mov dword ptr [esi + 0124h], ebx
mov dword ptr [esi + 0118h], ebx
mov dword ptr [esi + 011Ch], ebx
mov dword ptr [esi + 0120h], ebx
mov dword ptr [esi + 0128h], edx
je short loc_54d63d
and eax, 0FFFFFFF7h
mov ecx, esi
mov dword ptr [esi + 040h], eax
call near ptr sub_546ff0
pop edi
pop ebx
pop esi
mov eax, ebp
pop ebp
ret 01Ch
loc_54d63d:
mov dl, byte ptr [ebp + 036h]
and dl, 7
cmp dl, 1
jbe short loc_54d679
cmp dl, 5
jae short loc_54d679
test byte ptr [ebp + 040h], 4
je short loc_54d679
mov dl, byte ptr [esi + 036h]
and dl, 7
cmp dl, 4
jne short loc_54d679
cmp ecx, ebx
jne short loc_54d679
or eax, 4
mov dword ptr [esi + 040h], eax
mov eax, 047C34FF3h
mov dword ptr [esi + 08Ch], eax
mov dword ptr [esi + 090h], eax
loc_54d679:
mov ecx, esi
call near ptr sub_546ff0
pop edi
pop ebx
pop esi
mov eax, ebp
pop ebp
ret 01Ch
db 090h,090h,090h,090h,090h,090h,090h
.text ends
end
