.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
public _ZN11CEventGroup5FlushEb
public loc_4ab390
public loc_4ab3b1
public loc_4ab3be
public loc_4ab3ce
public loc_4ab3cf
public loc_4ab3e0
public loc_4ab3f2
public loc_4ab3fd
public loc_4ab416
.text segment byte public use32 'CODE'
_ZN11CEventGroup5FlushEb:
push ecx
mov al, byte ptr [esp + 8]
push ebp
push esi
xor ebp, ebp
test al, al
push edi
mov esi, ecx
mov dword ptr [esp + 0Ch], ebp
je short loc_4ab3cf
cmp dword ptr [esi + 8], ebp
jle short loc_4ab3cf
push ebx
lea ebx, [esi + 0Ch]
db 08Dh,049h,00h ; lea ecx, [ecx]
loc_4ab390:
mov edi, dword ptr [ebx]
mov eax, dword ptr [edi]
mov ecx, edi
call dword ptr [eax + 4]
cmp eax, 020h
jne short loc_4ab3b1
mov ecx, dword ptr [edi + 010h]
test ecx, ecx
je short loc_4ab3b1
mov edx, dword ptr [ecx]
call dword ptr [edx + 010h]
cmp eax, 0F3h
je short loc_4ab3be
loc_4ab3b1:
mov eax, dword ptr [esi + 8]
inc ebp
add ebx, 4
cmp ebp, eax
jl short loc_4ab390
jmp short loc_4ab3ce
loc_4ab3be:
mov eax, dword ptr [esi + ebp*4 + 0Ch]
mov dword ptr [esp + 010h], eax
mov dword ptr [esi + ebp*4 + 0Ch], 0
loc_4ab3ce:
pop ebx
loc_4ab3cf:
mov eax, dword ptr [esi + 8]
xor ebp, ebp
test eax, eax
jle short loc_4ab3fd
lea edi, [esi + 0Ch]
jmp short loc_4ab3e0
db 08Dh,049h,00h ; lea ecx, [ecx]
loc_4ab3e0:
mov ecx, dword ptr [edi]
test ecx, ecx
je short loc_4ab3f2
mov edx, dword ptr [ecx]
push 1
call dword ptr [edx]
mov dword ptr [edi], 0
loc_4ab3f2:
mov eax, dword ptr [esi + 8]
inc ebp
add edi, 4
cmp ebp, eax
jl short loc_4ab3e0
loc_4ab3fd:
mov eax, dword ptr [esp + 0Ch]
test eax, eax
mov dword ptr [esi + 8], 0
je short loc_4ab416
mov dword ptr [esi + 0Ch], eax
mov dword ptr [esi + 8], 1
loc_4ab416:
pop edi
pop esi
pop ebp
pop ecx
ret 4
db 090h,090h,090h
.text ends
end
