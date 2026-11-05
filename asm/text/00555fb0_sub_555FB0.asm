.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _controlledCraneNumber:byte
public _sub_555FB0
public loc_555fc5
public loc_555fce
public loc_555fd7
public loc_555fe0
public loc_555fef
.text segment byte public use32 'CODE'
_sub_555FB0:
mov al, byte ptr [ecx + 0325h]
cmp al, 4
mov ecx, dword ptr ds:[_controlledCraneNumber]
jne short loc_555fc5
cmp ecx, 1
je short loc_555fef
loc_555fc5:
cmp al, 5
jne short loc_555fce
cmp ecx, 2
je short loc_555fef
loc_555fce:
cmp al, 7
jne short loc_555fd7
cmp ecx, 3
je short loc_555fef
loc_555fd7:
cmp al, 6
jne short loc_555fe0
cmp ecx, 4
je short loc_555fef
loc_555fe0:
cmp al, 1
je short loc_555fef
cmp al, 3
je short loc_555fef
cmp al, 2
je short loc_555fef
xor al, al
ret
loc_555fef:
mov al, 1
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
