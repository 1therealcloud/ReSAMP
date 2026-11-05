.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN11CEscalators4InitEv:near
extern _ZN12CPlaneTrails6aArrayE:byte
extern _ZN12CPointLights4InitEv:near
extern unk_c71768:byte
public _ZN13CMovingThings4InitEv
public loc_717d06
.text segment byte public use32 'CODE'
_ZN13CMovingThings4InitEv:
mov edx, offset _ZN12CPlaneTrails6aArrayE
push edi
loc_717d06:
mov edi, edx
xor eax, eax
add edx, 0100h
cmp edx, offset unk_c71768
mov ecx, 010h
rep stosd
jl short loc_717d06
call near ptr _ZN12CPointLights4InitEv
pop edi
jmp near ptr _ZN11CEscalators4InitEv
db 090h,090h,090h,090h,090h,090h
.text ends
end
