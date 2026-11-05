.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN6CWorld19ms_nCurrentScanCodeE:byte
public _sub_5639D0
public loc_5639e6
public loc_563a02
public loc_563a0a
.text segment byte public use32 'CODE'
_sub_5639D0:
mov eax, dword ptr [esp + 4]
mov ecx, dword ptr [eax]
test ecx, ecx
je short loc_563a0a
mov dx, word ptr ds:[_ZN6CWorld19ms_nCurrentScanCodeE]
push esi
mov esi, dword ptr [esp + 0Ch]
loc_5639e6:
mov eax, dword ptr [ecx]
cmp word ptr [eax + 02Ch], dx
je short loc_563a02
mov word ptr [eax + 02Ch], dx
movsx edx, word ptr [eax + 022h]
lea eax, [esi + edx*4]
inc dword ptr [eax]
mov dx, word ptr ds:[_ZN6CWorld19ms_nCurrentScanCodeE]
loc_563a02:
mov ecx, dword ptr [ecx + 4]
test ecx, ecx
jne short loc_5639e6
pop esi
loc_563a0a:
ret
db 090h,090h,090h,090h,090h
.text ends
end
