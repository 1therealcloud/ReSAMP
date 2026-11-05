.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
public _ZN20CAEStreamTransformer15TransformBufferEPvmm
public loc_4f17e7
public loc_4f17fb
.text segment byte public use32 'CODE'
_ZN20CAEStreamTransformer15TransformBufferEPvmm:
push esi
mov esi, dword ptr [esp + 0Ch]
test esi, esi
push edi
mov edi, ecx
jbe short loc_4f17fb
mov eax, dword ptr [esp + 0Ch]
mov edx, dword ptr [esp + 014h]
sub edx, eax
push ebx
loc_4f17e7:
mov bl, byte ptr [eax]
lea ecx, [edx + eax*1]
and ecx, 0Fh
mov cl, byte ptr [ecx + edi*1]
xor bl, cl
mov byte ptr [eax], bl
inc eax
dec esi
jne short loc_4f17e7
pop ebx
loc_4f17fb:
pop edi
pop esi
ret 0Ch
.text ends
end
