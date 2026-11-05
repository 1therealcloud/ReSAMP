.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN19CGenericGameStorage20SaveDataToWorkBufferEPvi:near
extern _ZN9CIplStore8ms_pPoolE:byte
public _ZN9CIplStore4SaveEv
public loc_5d5450
public loc_5d5477
public loc_5d547c
.text segment byte public use32 'CODE'
_ZN9CIplStore4SaveEv:
sub esp, 8
push esi
push edi
lea eax, [esp + 0Ch]
push 4
push eax
mov dword ptr [esp + 014h], 0100h
call near ptr _ZN19CGenericGameStorage20SaveDataToWorkBufferEPvi
add esp, 8
mov edi, 1
mov esi, 034h
jmp short loc_5d5450
db 08Dh,0A4h,024h,00h,00h,00h,00h ; lea esp, [esp]
nop
loc_5d5450:
mov eax, dword ptr ds:[_ZN9CIplStore8ms_pPoolE]
mov ecx, dword ptr [eax + 4]
cmp byte ptr [edi + ecx*1], 0
js short loc_5d5477
mov eax, dword ptr [eax]
add eax, esi
je short loc_5d5477
mov cl, byte ptr [eax + 02Dh]
test cl, cl
je short loc_5d5477
mov cl, byte ptr [eax + 02Fh]
test cl, cl
mov byte ptr [esp + 0Bh], 1
jne short loc_5d547c
loc_5d5477:
mov byte ptr [esp + 0Bh], 0
loc_5d547c:
lea edx, [esp + 0Bh]
push 1
push edx
call near ptr _ZN19CGenericGameStorage20SaveDataToWorkBufferEPvi
add esp, 8
add esi, 034h
inc edi
cmp esi, 03400h
jb short loc_5d5450
pop edi
mov al, 1
pop esi
add esp, 8
ret
db 090h
.text ends
end
