.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
public sub_5f8650
public loc_5f8663
public loc_5f8675
.text segment byte public use32 'CODE'
sub_5f8650:
push esi
lea esi, [ecx + 0ACh]
push edi
mov edi, dword ptr [esp + 0Ch]
or eax, 0FFFFFFFFh
xor ecx, ecx
mov edx, esi
loc_5f8663:
cmp dword ptr [edx], edi
je short loc_5f8675
inc ecx
add edx, 014h
cmp ecx, 8
jl short loc_5f8663
pop edi
pop esi
ret 4
loc_5f8675:
lea eax, [ecx + ecx*4]
mov eax, dword ptr [esi + eax*4 + 8]
pop edi
pop esi
ret 4
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
