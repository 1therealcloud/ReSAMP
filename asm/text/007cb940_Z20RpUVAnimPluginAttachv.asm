.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern UVAnimOffset:byte
extern _UVAnimClose:near
extern _UVAnimConstructor:near
extern _UVAnimCopy:near
extern _UVAnimDestructor:near
extern _UVAnimOpen:near
extern _UVAnimRead:near
extern _UVAnimSize:near
extern _UVAnimWrite:near
extern _Z22RwEngineRegisterPluginijPFPvS_iiES1_:near
extern _Z24RpMaterialRegisterPluginijPFPvS_iiES1_PFS_S_PKviiE:near
extern _Z30RpMaterialRegisterPluginStreamjPFP8RwStreamS0_iPviiEPFS0_S0_iPKviiEPFiS5_iiE:near
public _Z20RpUVAnimPluginAttachv
public loc_7cb9ac
.text segment byte public use32 'CODE'
_Z20RpUVAnimPluginAttachv:
push offset _UVAnimClose
push offset _UVAnimOpen
push 0135h
push 0
call near ptr _Z22RwEngineRegisterPluginijPFPvS_iiES1_
add esp, 010h
test eax, eax
jl short loc_7cb9ac
push offset _UVAnimCopy
push offset _UVAnimDestructor
push offset _UVAnimConstructor
push 0135h
push 028h
call near ptr _Z24RpMaterialRegisterPluginijPFPvS_iiES1_PFS_S_PKviiE
push offset _UVAnimSize
push offset _UVAnimWrite
push offset _UVAnimRead
push 0135h
mov dword ptr ds:[UVAnimOffset], eax
call near ptr _Z30RpMaterialRegisterPluginStreamjPFP8RwStreamS0_iPviiEPFS0_S0_iPKviiEPFiS5_iiE
add esp, 024h
test eax, eax
jl short loc_7cb9ac
mov eax, dword ptr ds:[UVAnimOffset]
test eax, eax
jl short loc_7cb9ac
mov eax, 1
ret
loc_7cb9ac:
xor eax, eax
ret
db 090h
.text ends
end
