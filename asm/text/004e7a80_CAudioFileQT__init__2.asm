.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern sub_818d70:near
extern sub_818db0:near
extern sub_818e70:near
extern sub_818f90:near
extern sub_818fb0:near
extern sub_819270:near
extern sub_8192b0:near
extern sub_819390:near
extern sub_819860:near
extern sub_81a300:near
extern sub_81c600:near
public _CAudioFileQT__init__2
public loc_4e7b1d
public loc_4e7b1f
public loc_4e7b50
public loc_4e7b61
public loc_4e7b6e
.text segment byte public use32 'CODE'
_CAudioFileQT__init__2:
push ecx
push esi
push edi
push 0
call near ptr sub_818db0
mov esi, eax
mov eax, dword ptr [esp + 014h]
push esi
push 1
push eax
call near ptr sub_81a300
add esp, 010h
call near ptr sub_819860
mov edi, eax
test di, di
jne near ptr loc_4e7b50
push 0
call near ptr sub_818db0
push 077617665h
lea ecx, [esp + 010h]
push ecx
push esi
mov dword ptr [esp + 018h], eax
call near ptr sub_81c600
add esp, 010h
test ax, ax
jne short loc_4e7b1d
mov edx, dword ptr [esp + 8]
push ebx
push ebp
push edx
call near ptr sub_8192b0
mov ebx, eax
mov eax, dword ptr [esp + 014h]
push eax
call near ptr sub_818f90
push ebx
call near ptr sub_818e70
mov ebp, dword ptr [esp + 028h]
mov dword ptr [ebp], eax
call near ptr sub_818d70
mov ecx, dword ptr [ebp]
mov edx, dword ptr [esp + 01Ch]
push ebx
push ecx
mov edi, eax
mov eax, dword ptr [edx]
push eax
call near ptr sub_819390
mov ecx, dword ptr [esp + 028h]
push ecx
call near ptr sub_818fb0
add esp, 01Ch
pop ebp
pop ebx
jmp short loc_4e7b1f
loc_4e7b1d:
xor edi, edi
loc_4e7b1f:
mov edx, dword ptr [esi]
mov ecx, dword ptr [edx + 4]
mov eax, dword ptr [esp + 018h]
mov dword ptr [eax + 028h], ecx
mov edx, dword ptr [esi]
movsx ecx, word ptr [edx + 018h]
mov dword ptr [eax + 4], ecx
mov edx, dword ptr [esi]
mov cx, word ptr [edx + 01Ah]
mov word ptr [eax + 03Eh], cx
mov edx, dword ptr [esi]
mov ecx, dword ptr [edx + 020h]
mov dword ptr [eax + 8], ecx
mov edx, dword ptr [esi]
mov cx, word ptr [edx + 01Ch]
mov word ptr [eax + 038h], cx
loc_4e7b50:
mov eax, dword ptr [esp + 8]
test eax, eax
je short loc_4e7b61
push eax
call near ptr sub_819270
add esp, 4
loc_4e7b61:
test esi, esi
je short loc_4e7b6e
push esi
call near ptr sub_819270
add esp, 4
loc_4e7b6e:
mov ax, di
pop edi
pop esi
pop ecx
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
