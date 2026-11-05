.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern sub_67ba80:near
public CTaskComplexStuckInAir__m20
public loc_67bd59
public loc_67bd6a
public loc_67bd7f
public loc_67bd92
public loc_67bdaf
public loc_67bde1
public loc_67bdfd
public loc_67bdff
public loc_67be0b
.text segment byte public use32 'CODE'
CTaskComplexStuckInAir__m20:
push esi
push edi
mov edi, ecx
mov ecx, dword ptr [edi + 8]
mov eax, dword ptr [ecx]
xor esi, esi
call dword ptr [eax + 010h]
cmp eax, 0D3h
jg near ptr loc_67bde1
je near ptr loc_67bdaf
sub eax, 0CBh
je short loc_67bd6a
sub eax, 5
jne near ptr loc_67be0b
mov eax, dword ptr [esp + 0Ch]
mov ecx, dword ptr [eax + 047Ch]
cmp word ptr [ecx + 0272h], si
push eax
mov ecx, edi
jne near ptr loc_67bdff
loc_67bd59:
push 0516h
call near ptr sub_67ba80
pop edi
mov esi, eax
pop esi
ret 4
loc_67bd6a:
mov eax, dword ptr [esp + 0Ch]
mov edx, dword ptr [eax + 047Ch]
cmp word ptr [edx + 0272h], 0
push eax
jne short loc_67bd92
loc_67bd7f:
push 0516h
mov ecx, edi
call near ptr sub_67ba80
pop edi
mov esi, eax
pop esi
ret 4
loc_67bd92:
mov ecx, dword ptr [eax + 0480h]
test ecx, ecx
mov ecx, edi
jne short loc_67bdff
push 0D3h
call near ptr sub_67ba80
pop edi
mov esi, eax
pop esi
ret 4
loc_67bdaf:
mov eax, dword ptr [esp + 0Ch]
mov ecx, dword ptr [eax + 047Ch]
cmp word ptr [ecx + 0272h], 0
push eax
jne short loc_67bdfd
mov ecx, dword ptr [eax + 0480h]
test ecx, ecx
mov ecx, edi
jne short loc_67bd59
push 038Ch
call near ptr sub_67ba80
pop edi
mov esi, eax
pop esi
ret 4
loc_67bde1:
cmp eax, 038Ch
jne short loc_67be0b
mov eax, dword ptr [esp + 0Ch]
mov edx, dword ptr [eax + 047Ch]
cmp word ptr [edx + 0272h], 0
push eax
je short loc_67bd7f
loc_67bdfd:
mov ecx, edi
loc_67bdff:
push 0CBh
call near ptr sub_67ba80
mov esi, eax
loc_67be0b:
pop edi
mov eax, esi
pop esi
ret 4
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
