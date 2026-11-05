.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern CPad__TriangleJustDown:near
public _ZN4CPad19MeleeAttackJustDownEb
public loc_5403ad
public loc_5403c8
public loc_5403d4
public loc_5403e2
.text segment byte public use32 'CODE'
_ZN4CPad19MeleeAttackJustDownEb:
cmp word ptr [ecx + 010Eh], 0
jne short loc_5403e2
cmp word ptr [ecx + 022h], 0
je short loc_5403ad
cmp word ptr [ecx + 052h], 0
jne short loc_5403ad
mov al, 1
ret 4
loc_5403ad:
mov al, byte ptr [esp + 4]
test al, al
je short loc_5403e2
cmp word ptr [ecx + 020h], 0
je short loc_5403c8
cmp word ptr [ecx + 050h], 0
jne short loc_5403c8
mov al, 2
ret 4
loc_5403c8:
cmp word ptr [ecx + 01Ch], 0
je short loc_5403d4
mov al, 3
ret 4
loc_5403d4:
call near ptr CPad__TriangleJustDown
test al, al
je short loc_5403e2
mov al, 4
ret 4
loc_5403e2:
xor al, al
ret 4
db 090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
