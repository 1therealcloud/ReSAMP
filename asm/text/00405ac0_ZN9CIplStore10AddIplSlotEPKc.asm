.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern CPool_CIplFile__allocate:near
extern _ZN9CIplStore8ms_pPoolE:byte
public _ZN9CIplStore10AddIplSlotEPKc
public loc_405b1f
.text segment byte public use32 'CODE'
_ZN9CIplStore10AddIplSlotEPKc:
mov ecx, dword ptr ds:[_ZN9CIplStore8ms_pPoolE]
push ebx
push esi
call near ptr CPool_CIplFile__allocate
mov ecx, 0C9742400h
mov dword ptr [eax + 8], ecx
mov dword ptr [eax + 4], ecx
mov ecx, 0FFFF8000h
xor bl, bl
mov edx, 07FFFh
mov word ptr [eax + 024h], cx
mov word ptr [eax + 028h], cx
mov ecx, dword ptr [esp + 0Ch]
lea esi, [eax + 010h]
mov byte ptr [eax + 02Dh], bl
mov byte ptr [eax + 02Eh], bl
mov dword ptr [eax], 049742400h
mov dword ptr [eax + 0Ch], 049742400h
mov word ptr [eax + 022h], dx
mov word ptr [eax + 026h], dx
mov word ptr [eax + 02Ah], 0FFFFh
mov byte ptr [eax + 02Ch], bl
mov byte ptr [eax + 031h], bl
sub esi, ecx
lea esp, [esp]
loc_405b1f:
mov dl, byte ptr [ecx]
mov byte ptr [ecx + esi*1], dl
inc ecx
cmp dl, bl
jne short loc_405b1f
mov byte ptr [eax + 030h], bl
mov byte ptr [eax + 02Fh], 1
mov ecx, dword ptr ds:[_ZN9CIplStore8ms_pPoolE]
sub eax, dword ptr [ecx]
mov ecx, eax
mov eax, 04EC4EC4Fh
imul ecx
mov eax, edx
sar eax, 4
mov edx, eax
shr edx, 01Fh
pop esi
add eax, edx
pop ebx
ret
db 0FFh,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
