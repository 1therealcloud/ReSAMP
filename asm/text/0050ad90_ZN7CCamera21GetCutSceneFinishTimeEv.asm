.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
public _ZN7CCamera21GetCutSceneFinishTimeEv
public loc_50adaf
public loc_50adbc
public loc_50add5
.text segment byte public use32 'CODE'
_ZN7CCamera21GetCutSceneFinishTimeEv:
movzx eax, byte ptr [ecx + 059h]
mov edx, eax
imul edx, edx, 0238h
add edx, ecx
cmp word ptr [edx + 0180h], 011h
jne short loc_50adaf
mov eax, dword ptr [edx + 0184h]
ret
loc_50adaf:
inc eax
and eax, 080000001h
jns short loc_50adbc
dec eax
or eax, 0FFFFFFFEh
inc eax
loc_50adbc:
imul eax, eax, 0238h
add eax, ecx
cmp word ptr [eax + 0180h], 011h
jne short loc_50add5
mov eax, dword ptr [eax + 0184h]
ret
loc_50add5:
xor eax, eax
ret
db 090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
