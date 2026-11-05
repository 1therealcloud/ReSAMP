.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern sub_696680:near
public CTaskComplexFollowLeaderAnyMeans__m20
public loc_696ce9
public loc_696d0d
public loc_696d21
public loc_696d37
public loc_696d5f
public loc_696d6e
.text segment byte public use32 'CODE'
CTaskComplexFollowLeaderAnyMeans__m20:
push esi
mov esi, ecx
mov ecx, dword ptr [esi + 8]
mov eax, dword ptr [ecx]
push edi
xor edi, edi
call dword ptr [eax + 010h]
cmp eax, 0391h
jg short loc_696d37
je short loc_696d21
cmp eax, 0CBh
je short loc_696ce9
cmp eax, 02CFh
jne near ptr loc_696d6e
loc_696ce9:
mov ecx, dword ptr [esi + 010h]
mov eax, dword ptr [ecx + 046Ch]
test ah, 1
mov ecx, esi
je short loc_696d0d
mov edx, dword ptr [esp + 0Ch]
push edx
push 039Ah
call near ptr sub_696680
pop edi
pop esi
ret 4
loc_696d0d:
mov eax, dword ptr [esp + 0Ch]
push eax
push 0391h
call near ptr sub_696680
pop edi
pop esi
ret 4
loc_696d21:
mov ecx, dword ptr [esp + 0Ch]
push ecx
push 0516h
mov ecx, esi
call near ptr sub_696680
pop edi
pop esi
ret 4
loc_696d37:
cmp eax, 039Ah
jne short loc_696d6e
mov eax, dword ptr [esp + 0Ch]
mov ecx, dword ptr [eax + 046Ch]
test ch, 1
push eax
mov ecx, esi
je short loc_696d5f
push 02CFh
call near ptr sub_696680
pop edi
pop esi
ret 4
loc_696d5f:
push 0CBh
call near ptr sub_696680
pop edi
pop esi
ret 4
loc_696d6e:
mov eax, edi
pop edi
pop esi
ret 4
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
