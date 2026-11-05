.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern __imp__GetKeyState@4:byte
public _sub_7470C0
public loc_7470f8
public loc_7470fc
public loc_74711f
public loc_747127
.text segment byte public use32 'CODE'
_sub_7470C0:
mov eax, dword ptr [esp + 8]
sub eax, 0A0h
push esi
mov esi, dword ptr [esp + 8]
mov dword ptr [esi], 0420h
je short loc_7470fc
dec eax
jne short loc_747127
push 0A1h
call dword ptr ds:[__imp__GetKeyState@4]
mov cl, byte ptr [esp + 010h]
shr eax, 0Fh
and eax, 1
db 03Ah,0C1h ; cmp al, cl
jne short loc_74711f
mov dword ptr [esi], 0417h
loc_7470f8:
mov al, 1
pop esi
ret
loc_7470fc:
push 0A0h
call dword ptr ds:[__imp__GetKeyState@4]
mov cl, byte ptr [esp + 010h]
shr eax, 0Fh
and eax, 1
db 03Ah,0C1h ; cmp al, cl
jne short loc_74711f
mov dword ptr [esi], 0416h
mov al, 1
pop esi
ret
loc_74711f:
cmp dword ptr [esi], 0420h
jne short loc_7470f8
loc_747127:
xor al, al
pop esi
ret
db 090h,090h,090h,090h,090h
.text ends
end
