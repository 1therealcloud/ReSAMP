.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
public _Z19ClipRadarTileCoordsRiS_
public loc_584b14
public loc_584b1f
public loc_584b21
public loc_584b34
public loc_584b41
.text segment byte public use32 'CODE'
_Z19ClipRadarTileCoordsRiS_:
mov edx, dword ptr [esp + 4]
mov ecx, dword ptr [edx]
xor al, al
test ecx, ecx
jge short loc_584b14
mov dword ptr [edx], 0
jmp short loc_584b1f
loc_584b14:
cmp ecx, 0Bh
jle short loc_584b21
mov dword ptr [edx], 0Bh
loc_584b1f:
mov al, 1
loc_584b21:
mov ecx, dword ptr [esp + 8]
mov edx, dword ptr [ecx]
test edx, edx
jge short loc_584b34
mov dword ptr [ecx], 0
mov al, 1
ret
loc_584b34:
cmp edx, 0Bh
jle short loc_584b41
mov dword ptr [ecx], 0Bh
mov al, 1
loc_584b41:
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
