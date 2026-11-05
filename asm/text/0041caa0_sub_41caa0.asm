.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _Z16FindPlayerWantedi:near
extern __ftol2:near
extern randomf:near
extern unk_858c88:byte
extern unk_858c8c:byte
extern unk_858c90:byte
extern unk_858c94:byte
public sub_41caa0
public loc_41cabd
public loc_41cad4
public loc_41cada
public loc_41cae0
public loc_41cafb
public loc_41cb16
public loc_41cb31
public loc_41cb4c
public loc_41cb50
.text segment byte public use32 'CODE'
sub_41caa0:
push -1
call near ptr _Z16FindPlayerWantedi
mov eax, dword ptr [eax + 02Ch]
add esp, 4
cmp eax, 6
db 0Fh,087h,096h,00h,00h,00h ; ja 0x41cb4c
db 0FFh,024h,085h,050h,0CBh,041h,00h ; jmp dword ptr [eax*4 + 0x41cb50]
loc_41cabd:
push 041800000h
push 041400000h
call near ptr randomf
add esp, 8
jmp near ptr __ftol2
loc_41cad4:
mov eax, 019h
ret
loc_41cada:
mov eax, 022h
ret
loc_41cae0:
mov eax, dword ptr [esp + 4]
mov ecx, dword ptr [eax + 0384h]
fld dword ptr [ecx + 088h]
fmul dword ptr ds:[unk_858c94]
jmp near ptr __ftol2
loc_41cafb:
mov edx, dword ptr [esp + 4]
mov eax, dword ptr [edx + 0384h]
fld dword ptr [eax + 088h]
fmul dword ptr ds:[unk_858c90]
jmp near ptr __ftol2
loc_41cb16:
mov ecx, dword ptr [esp + 4]
mov edx, dword ptr [ecx + 0384h]
fld dword ptr [edx + 088h]
fmul dword ptr ds:[unk_858c8c]
jmp near ptr __ftol2
loc_41cb31:
mov eax, dword ptr [esp + 4]
mov ecx, dword ptr [eax + 0384h]
fld dword ptr [ecx + 088h]
fmul dword ptr ds:[unk_858c88]
jmp near ptr __ftol2
loc_41cb4c:
xor eax, eax
ret
db 090h
loc_41cb50:
dd offset loc_41cabd
db 0D4h,0CAh,041h,00h,0DAh,0CAh,041h,00h,0E0h,0CAh,041h,00h,0FBh,0CAh,041h,00h
db 016h,0CBh,041h,00h,031h,0CBh,041h,00h,090h,090h,090h,090h
.text ends
end
