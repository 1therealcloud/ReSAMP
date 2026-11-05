.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
public _ZN19CUpsideDownCarCheck20AreAnyCarsUpsideDownEv
public loc_4638a3
public loc_4638b9
public loc_4638c4
.text segment byte public use32 'CODE'
_ZN19CUpsideDownCarCheck20AreAnyCarsUpsideDownEv:
xor edx, edx
push edi
loc_4638a3:
movzx eax, dx
mov edi, dword ptr [ecx + eax*8]
test edi, edi
lea eax, [ecx + eax*8]
jl short loc_4638b9
cmp dword ptr [eax + 4], 07D0h
ja short loc_4638c4
loc_4638b9:
inc edx
cmp dx, 6
jb short loc_4638a3
xor al, al
pop edi
ret
loc_4638c4:
mov al, 1
pop edi
ret
db 090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
