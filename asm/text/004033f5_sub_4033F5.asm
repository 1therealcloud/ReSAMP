.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern GetModuleHandleA:near
extern GetProcAddress:near
extern LoadLibraryA:near
extern _sub_401FBB:near
extern _sub_4024C0:near
extern _sub_403B03:near
extern unk_c9e1e2:byte
extern unk_c9e1fb:byte
extern unk_c9e333:byte
extern unk_c9e3c3:byte
extern unk_c9e3c7:byte
extern unk_c9e3cb:byte
extern unk_c9e3d6:byte
extern unk_c9e3e3:byte
extern unk_c9e3f0:byte
extern unk_c9e3fb:byte
extern unk_c9e408:byte
extern unk_c9e40c:byte
extern unk_c9e410:byte
extern unk_c9e418:byte
extern unk_c9e41c:byte
extern unk_c9e573:byte
extern unk_c9e58f:byte
extern unk_c9e5c4:byte
extern unk_c9e5cf:byte
extern unk_c9e61b:byte
extern unk_c9e8e2:byte
extern unk_c9e93e:byte
extern unk_c9e9a2:byte
extern unk_c9e9ae:byte
extern unk_c9e9c7:byte
public _sub_4033F5
public loc_403413
public loc_403453
public loc_403478
public loc_4034f8
public loc_40354c
public loc_4035bc
public loc_4035d9
public loc_4035de
public loc_4035ef
.text segment byte public use32 'CODE'
_sub_4033F5:
pushad
lea esi, ds:[unk_c9e9ae]
cmp dword ptr [esi], -1
je short loc_403413
pushad
lea esi, ds:[unk_c9e573]
call dword ptr [esi]
lea esi, ds:[unk_c9e9a2]
mov dword ptr [esi], eax
popad
loc_403413:
lea esi, ds:[unk_c9e9ae]
cmp dword ptr [esi], -1
jne near ptr loc_4035de
lea eax, ds:[unk_c9e3e3]
push eax
call near ptr GetModuleHandleA
lea esi, ds:[unk_c9e408]
mov dword ptr [esi], eax
lea eax, ds:[unk_c9e3f0]
push eax
call near ptr GetModuleHandleA
cmp eax, 0
jne short loc_403453
lea eax, ds:[unk_c9e3f0]
push eax
call near ptr LoadLibraryA
loc_403453:
lea esi, ds:[unk_c9e40c]
mov dword ptr [esi], eax
lea eax, ds:[unk_c9e3fb]
push eax
call near ptr GetModuleHandleA
cmp eax, 0
jne short loc_403478
lea eax, ds:[unk_c9e3fb]
push eax
call near ptr LoadLibraryA
loc_403478:
lea esi, ds:[unk_c9e410]
mov dword ptr [esi], eax
call near ptr _sub_401FBB
lea esi, ds:[unk_c9e573]
call dword ptr [esi]
lea esi, ds:[unk_c9e9a2]
mov dword ptr [esi], eax
lea esi, ds:[unk_c9e1fb]
mov dword ptr [esi], 094h
push esi
lea esi, ds:[unk_c9e61b]
call dword ptr [esi]
lea esi, ds:[unk_c9e1fb]
mov eax, dword ptr [esi + 010h]
lea esi, ds:[unk_c9e9ae]
mov dword ptr [esi], eax
cmp eax, 2
je near ptr loc_4035d9
cmp eax, 1
je near ptr loc_4035d9
lea eax, ds:[unk_c9e3cb]
push eax
lea esi, ds:[unk_c9e408]
mov eax, dword ptr [esi]
push eax
call near ptr GetProcAddress
cmp eax, 0
jne short loc_4034f8
lea esi, ds:[unk_c9e9ae]
mov dword ptr [esi], 0Ch
jmp near ptr loc_4035bc
loc_4034f8:
lea esi, ds:[unk_c9e3c7]
mov dword ptr [esi], eax
lea esi, ds:[unk_c9e408]
mov eax, dword ptr [esi]
lea esi, ds:[unk_c9e3d6]
push esi
push eax
call near ptr GetProcAddress
lea esi, ds:[unk_c9e3c3]
mov dword ptr [esi], eax
mov eax, 04000h
push eax
lea eax, ds:[unk_c9e333]
push eax
lea eax, ds:[unk_c9e41c]
push eax
lea esi, ds:[unk_c9e5cf]
call dword ptr [esi]
cmp eax, -1
jne short loc_40354c
lea esi, ds:[unk_c9e9ae]
mov dword ptr [esi], 0Dh
jmp short loc_4035bc
loc_40354c:
lea esi, ds:[unk_c9e9ae]
mov dword ptr [esi], 0Bh
push 0
lea esi, ds:[unk_c9e1e2]
call dword ptr [esi]
lea esi, ds:[unk_c9e418]
mov dword ptr [esi], eax
push 0
push 0
lea eax, ds:[unk_c9e93e]
push eax
push 3
push 2
lea eax, ds:[unk_c9e41c]
push eax
lea esi, ds:[unk_c9e418]
mov eax, dword ptr [esi]
push eax
lea esi, ds:[unk_c9e3c7]
call dword ptr [esi]
push 0
push 2
lea esi, ds:[unk_c9e5c4]
push esi
lea esi, ds:[unk_c9e93e]
call dword ptr [esi]
lea esi, ds:[unk_c9e5c4]
cmp word ptr [esi], 0
je short loc_4035bc
lea esi, ds:[unk_c9e9ae]
mov dword ptr [esi], 0Ah
loc_4035bc:
push esi
push eax
lea esi, ds:[unk_c9e8e2]
mov eax, dword ptr ds:[unk_c9e9ae]
mov dword ptr [esi], eax
lea esi, ds:[unk_c9e9ae]
mov dword ptr [esi], 0Ah
pop eax
pop esi
loc_4035d9:
call near ptr _sub_4024C0
loc_4035de:
popad
call near ptr _sub_403B03
jb short loc_4035ef
lea ebp, ds:[unk_c9e9c7]
call dword ptr [ebp]
loc_4035ef:
pushad
lea esi, ds:[unk_c9e9a2]
push dword ptr [esi]
lea esi, ds:[unk_c9e58f]
call dword ptr [esi]
popad
ret
add byte ptr [ecx], al
add al, byte ptr [ebx]
add al, 018h
db 019h,05h,06h,07h,08h,09h ; sbb dword ptr [0x9080706], eax
or cl, byte ptr [ebx]
or al, 0Dh
push cs
adc al, 01Bh
add byte ptr [ecx], al
add al, byte ptr [ebx]
add al, 5
push es
pop es
or byte ptr [ecx], cl
or cl, byte ptr [ebx]
push cs
db 0Fh,010h,011h ; movups xmm2, xmmword ptr [ecx]
adc dl, byte ptr [ebx]
adc al, 021h
adc eax, 019181716h
sbb bl, byte ptr [ebx]
sbb al, 01Dh
push ds
pop ds
and byte ptr [edx], ah
db 028h,050h
.text ends
end
