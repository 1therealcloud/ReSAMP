.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
public _ZN14CKeyboardState5ClearEv
.text segment byte public use32 'CODE'
_ZN14CKeyboardState5ClearEv:
mov edx, ecx
xor eax, eax
push edi
mov ecx, 6
mov edi, edx
rep stosd
lea edi, [edx + 018h]
mov ecx, 080h
rep stosd
mov word ptr [edx + 0224h], ax
mov word ptr [edx + 0222h], ax
mov word ptr [edx + 0220h], ax
mov word ptr [edx + 021Eh], ax
mov word ptr [edx + 021Ch], ax
mov word ptr [edx + 021Ah], ax
mov word ptr [edx + 0218h], ax
mov word ptr [edx + 022Ch], ax
mov word ptr [edx + 022Ah], ax
mov word ptr [edx + 0228h], ax
mov word ptr [edx + 0226h], ax
mov word ptr [edx + 0232h], ax
mov word ptr [edx + 023Ah], ax
mov word ptr [edx + 0238h], ax
mov word ptr [edx + 0236h], ax
mov word ptr [edx + 0234h], ax
mov word ptr [edx + 0246h], ax
mov word ptr [edx + 0244h], ax
mov word ptr [edx + 0242h], ax
mov word ptr [edx + 0240h], ax
mov word ptr [edx + 023Eh], ax
mov word ptr [edx + 024Eh], ax
mov word ptr [edx + 024Ch], ax
mov word ptr [edx + 024Ah], ax
mov word ptr [edx + 0248h], ax
mov word ptr [edx + 0230h], ax
mov word ptr [edx + 022Eh], ax
mov word ptr [edx + 0252h], ax
mov word ptr [edx + 0250h], ax
mov word ptr [edx + 025Ah], ax
mov word ptr [edx + 0258h], ax
mov word ptr [edx + 0256h], ax
mov word ptr [edx + 0254h], ax
mov word ptr [edx + 0268h], ax
mov word ptr [edx + 0266h], ax
mov word ptr [edx + 0264h], ax
mov word ptr [edx + 0262h], ax
mov word ptr [edx + 025Eh], ax
mov word ptr [edx + 0260h], ax
mov word ptr [edx + 025Ch], ax
mov word ptr [edx + 026Eh], ax
mov word ptr [edx + 026Ch], ax
mov word ptr [edx + 026Ah], ax
pop edi
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
