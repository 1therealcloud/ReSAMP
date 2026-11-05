.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern __ftol2:near
extern _rand:near
extern unk_858b14:byte
public sub_5948c0
public loc_5948f7
public loc_594901
public loc_594912
.text segment byte public use32 'CODE'
sub_5948c0:
sub esp, 8
push esi
mov esi, ecx
movsx eax, byte ptr [esi + 0Fh]
push edi
mov dword ptr [esp + 0Ch], eax
call near ptr _rand
and eax, 0FFFFh
mov dword ptr [esp + 8], eax
fild dword ptr [esp + 8]
fmul dword ptr ds:[unk_858b14]
fimul dword ptr [esp + 0Ch]
call near ptr __ftol2
xor edi, edi
xor ecx, ecx
lea edx, [esi + 010h]
loc_5948f7:
cmp dword ptr [edx], 0
je short loc_594901
cmp edi, eax
je short loc_594912
inc edi
loc_594901:
inc ecx
add edx, 4
cmp ecx, 8
jl short loc_5948f7
pop edi
pop esi
xor eax, eax
add esp, 8
ret
loc_594912:
mov eax, dword ptr [esi + ecx*4 + 010h]
pop edi
pop esi
add esp, 8
ret
db 090h,090h,090h,090h
.text ends
end
