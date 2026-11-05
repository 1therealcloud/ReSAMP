.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _VideoMemoryRasters:byte
extern __RwD3D9RasterExtOffset:byte
extern unk_c97c2c:byte
public __rxD3D9VideoMemoryRasterListRelease
public loc_4cb650
public loc_4cb672
public loc_4cb693
public loc_4cb6a7
public loc_4cb6c3
public loc_4cb6d0
public loc_4cb6dc
public loc_4cb6e0
.text segment byte public use32 'CODE'
__rxD3D9VideoMemoryRasterListRelease:
mov ecx, dword ptr ds:[_VideoMemoryRasters]
test ecx, ecx
db 0Fh,084h,08Eh,00h,00h,00h ; je 0x4cb6dc
push esi
push edi
loc_4cb650:
mov eax, dword ptr [ecx]
mov edi, dword ptr [ecx + 4]
cmp dword ptr [eax], eax
mov edx, dword ptr ds:[__RwD3D9RasterExtOffset]
lea esi, [edx + eax*1]
db 075h,06Eh ; jne 0x4cb6d0
movzx eax, byte ptr [eax + 020h]
cmp eax, 5
db 077h,065h ; ja 0x4cb6d0
db 0FFh,024h,085h ; jmp dword ptr [eax*4 + 0x4cb6e0]
dd offset loc_4cb6e0
loc_4cb672:
mov eax, dword ptr [esi]
test eax, eax
je short loc_4cb6d0
mov ecx, dword ptr [esi + 018h]
cmp ecx, 046h
jl short loc_4cb6d0
cmp ecx, 050h
jg short loc_4cb6d0
mov ecx, dword ptr [eax]
push eax
call dword ptr [ecx + 8]
mov dword ptr [esi], 0
jmp short loc_4cb6d0
loc_4cb693:
mov eax, dword ptr [esi]
test eax, eax
je short loc_4cb6d0
mov edx, dword ptr [eax]
push eax
call dword ptr [edx + 8]
mov dword ptr [esi], 0
jmp short loc_4cb6d0
loc_4cb6a7:
mov eax, dword ptr [esi]
test eax, eax
je short loc_4cb6d0
cmp eax, dword ptr ds:[unk_c97c2c]
je short loc_4cb6d0
mov ecx, dword ptr [eax]
push eax
call dword ptr [ecx + 8]
mov dword ptr [esi], 0
jmp short loc_4cb6d0
loc_4cb6c3:
mov esi, dword ptr [esi + 01Ch]
test esi, esi
je short loc_4cb6d0
mov edx, dword ptr [esi]
push esi
call dword ptr [edx + 8]
loc_4cb6d0:
test edi, edi
mov ecx, edi
db 0Fh,085h,076h,0FFh,0FFh,0FFh ; jne 0x4cb650
pop edi
pop esi
loc_4cb6dc:
ret
db 08Dh,049h,00h ; lea ecx, [ecx]
loc_4cb6e0:
dd offset loc_4cb672
dd offset loc_4cb6a7
dd offset loc_4cb6c3
dd offset loc_4cb6d0
dd offset loc_4cb672
dd offset loc_4cb693
nop
nop
nop
nop
nop
nop
nop
nop
.text ends
end
