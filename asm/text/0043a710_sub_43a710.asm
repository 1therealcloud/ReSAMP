.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern unk_969570:byte
public sub_43a710
public loc_43a72e
public loc_43a749
.text segment byte public use32 'CODE'
sub_43a710:
push esi
mov esi, ecx
mov ax, word ptr [esi + 8]
test ax, ax
jl short loc_43a72e
movsx eax, ax
lea ecx, [eax + eax*2]
lea ecx, [ecx*8 + unk_969570]
call near ptr sub_43a710
loc_43a72e:
mov ax, word ptr [esi + 0Ah]
test ax, ax
jl short loc_43a749
movsx eax, ax
lea ecx, [eax + eax*2]
lea ecx, [ecx*8 + unk_969570]
call near ptr sub_43a710
loc_43a749:
or eax, 0FFFFFFFFh
mov byte ptr [esi], 0
mov word ptr [esi + 0Ah], ax
mov word ptr [esi + 8], ax
mov dword ptr [esi + 010h], 0
mov dword ptr [esi + 014h], 0
mov dword ptr [esi + 0Ch], 0
pop esi
ret
db 090h,090h
.text ends
end
