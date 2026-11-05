.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern __ftol2:near
extern unk_858fc4:byte
public _CAudioFileWindowsMedia__getCurrentTimeInMS
public loc_502b43
.text segment byte public use32 'CODE'
_CAudioFileWindowsMedia__getCurrentTimeInMS:
mov al, byte ptr [ecx + 8]
sub esp, 8
test al, al
je short loc_502b43
mov eax, dword ptr [ecx + 010h]
mov edx, dword ptr [ecx + 018h]
add edx, eax
mov eax, dword ptr [ecx + 01Ch]
adc eax, dword ptr [ecx + 014h]
mov ecx, eax
and eax, 07FFFFFFFh
db 089h,054h,024h,00h ; mov dword ptr [esp], edx
mov dword ptr [esp + 4], eax
db 0DFh,06Ch,024h,00h ; fild qword ptr [esp]
and ecx, 080000000h
mov dword ptr [esp + 4], ecx
db 0C7h,044h,024h,00h,00h,00h,00h,00h ; mov dword ptr [esp], 0
db 0DFh,06Ch,024h,00h ; fild qword ptr [esp]
fchs
faddp st(1), st(0)
fmul dword ptr ds:[unk_858fc4]
add esp, 8
jmp near ptr __ftol2
loc_502b43:
or eax, 0FFFFFFFFh
add esp, 8
ret
db 090h,090h,090h,090h,090h,090h
.text ends
end
