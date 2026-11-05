.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern fZero:byte
extern unk_858c58:byte
public _ZN13CAEBankLoader16GetSoundHeadroomEts
public loc_4e01f0
.text segment byte public use32 'CODE'
_ZN13CAEBankLoader16GetSoundHeadroomEts:
mov al, byte ptr [ecx + 014h]
test al, al
jne short loc_4e01f0
fld dword ptr ds:[fZero]
ret 8
loc_4e01f0:
movsx edx, word ptr [esp + 8]
movzx eax, word ptr [esp + 4]
imul edx, edx, 012D4h
lea eax, [eax + eax*2]
lea edx, [edx + eax*4]
mov eax, dword ptr [ecx]
movsx ecx, word ptr [edx + eax*1 + 01Eh]
mov dword ptr [esp + 8], ecx
fild dword ptr [esp + 8]
fmul dword ptr ds:[unk_858c58]
ret 8
db 090h,090h
.text ends
end
