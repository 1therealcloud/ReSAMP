.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern sub_62fd50:near
public CTask_86DE04__m20
public loc_637897
public loc_6378a9
public loc_6378bf
.text segment byte public use32 'CODE'
CTask_86DE04__m20:
push esi
mov esi, ecx
mov ecx, dword ptr [esi + 8]
mov eax, dword ptr [ecx]
push edi
xor edi, edi
call dword ptr [eax + 010h]
cmp eax, 0D6h
je short loc_6378a9
cmp eax, 02C1h
jne short loc_6378bf
mov eax, dword ptr [esp + 0Ch]
mov ecx, dword ptr [eax + 058Ch]
test ecx, ecx
je short loc_637897
mov ecx, dword ptr [eax + 046Ch]
test ch, 1
je short loc_637897
push eax
push 0D6h
mov ecx, esi
call near ptr sub_62fd50
pop edi
pop esi
ret 4
loc_637897:
push eax
push 0516h
mov ecx, esi
call near ptr sub_62fd50
pop edi
pop esi
ret 4
loc_6378a9:
mov ecx, dword ptr [esp + 0Ch]
push ecx
push 0516h
mov ecx, esi
call near ptr sub_62fd50
pop edi
pop esi
ret 4
loc_6378bf:
mov eax, edi
pop edi
pop esi
ret 4
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
