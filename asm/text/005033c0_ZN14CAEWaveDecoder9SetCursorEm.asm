.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN13CAEDataStream4SeekEli:near
extern __ftol2:near
extern unk_858c54:byte
extern unk_858cdc:byte
extern unk_858ff8:byte
public _ZN14CAEWaveDecoder9SetCursorEm
public loc_5033dc
public loc_5033fa
public loc_503418
public loc_503423
.text segment byte public use32 'CODE'
_ZN14CAEWaveDecoder9SetCursorEm:
push esi
mov esi, ecx
mov al, byte ptr [esi + 8]
test al, al
je short loc_503423
mov eax, dword ptr [esp + 8]
fild dword ptr [esp + 8]
test eax, eax
jge short loc_5033dc
fadd dword ptr ds:[unk_858c54]
loc_5033dc:
mov ecx, dword ptr [esi + 028h]
fmul dword ptr ds:[unk_858cdc]
shl ecx, 2
test ecx, ecx
mov dword ptr [esp + 8], ecx
fild dword ptr [esp + 8]
jge short loc_5033fa
fadd dword ptr ds:[unk_858c54]
loc_5033fa:
fmulp st(1), st(0)
fadd dword ptr ds:[unk_858ff8]
call near ptr __ftol2
mov edx, eax
and edx, 080000001h
push 0
jns short loc_503418
dec edx
or edx, 0FFFFFFFEh
inc edx
loc_503418:
mov ecx, dword ptr [esi + 0Ch]
add edx, eax
push edx
call near ptr _ZN13CAEDataStream4SeekEli
loc_503423:
pop esi
ret 4
db 090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
