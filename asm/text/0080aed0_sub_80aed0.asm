.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _RwEngineInstance:byte
public sub_80aed0
public loc_80aee4
public loc_80af39
public loc_80af4e
.text segment byte public use32 'CODE'
sub_80aed0:
push ebp
mov ebp, dword ptr [esp + 014h]
test ebp, ebp
je short loc_80af4e
push ebx
mov ebx, dword ptr [esp + 014h]
push esi
mov esi, dword ptr [esp + 014h]
push edi
loc_80aee4:
mov eax, ebx
and eax, 0Fh
lea esi, [esi + eax*4 + 01Ch]
cmp dword ptr [esi], 0
jne short loc_80af39
mov ecx, dword ptr [esp + 014h]
mov eax, dword ptr ds:[_RwEngineInstance]
push 030411h
mov edx, dword ptr [ecx + 04004h]
push edx
call dword ptr [eax + 0144h]
mov edx, eax
add esp, 8
mov ecx, 010h
xor eax, eax
lea edi, [edx + 01Ch]
mov dword ptr [esi], edx
cmp ebp, 1
rep stosd
jne short loc_80af39
mov byte ptr [edx + 018h], al
mov dword ptr [edx], eax
mov dword ptr [edx + 4], eax
mov dword ptr [edx + 8], eax
mov dword ptr [edx + 0Ch], eax
mov dword ptr [edx + 010h], eax
mov dword ptr [edx + 014h], eax
loc_80af39:
mov esi, dword ptr [esi]
mov ecx, ebx
dec ebp
shr ecx, 4
test ebp, ebp
mov ebx, ecx
jne short loc_80aee4
mov eax, esi
pop edi
pop esi
pop ebx
pop ebp
ret
loc_80af4e:
mov eax, dword ptr [esp + 0Ch]
pop ebp
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
