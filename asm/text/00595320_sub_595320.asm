.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern sub_5950d0:near
extern sub_595250:near
public sub_595320
public loc_59533a
public loc_595370
.text segment byte public use32 'CODE'
sub_595320:
push esi
push 2
mov esi, ecx
call near ptr sub_595250
test al, al
je short loc_59533a
mov byte ptr [esi + 0Eh], 0
mov ecx, esi
pop esi
jmp near ptr sub_5950d0
loc_59533a:
push 0
mov ecx, esi
call near ptr sub_595250
test al, al
jne short loc_595370
push 6
mov ecx, esi
call near ptr sub_595250
test al, al
jne short loc_595370
push 1
mov ecx, esi
call near ptr sub_595250
neg al
sbb al, al
and al, 3
dec al
mov byte ptr [esi + 0Eh], al
mov ecx, esi
pop esi
jmp near ptr sub_5950d0
loc_595370:
mov byte ptr [esi + 0Eh], 1
mov ecx, esi
pop esi
jmp near ptr sub_5950d0
db 090h,090h,090h,090h
.text ends
end
