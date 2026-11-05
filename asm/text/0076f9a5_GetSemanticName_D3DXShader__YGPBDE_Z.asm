.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern aBinormal:byte
extern aBlendindices:byte
extern aBlendweight:byte
extern aColor:byte
extern aDepth:byte
extern aFog:byte
extern aNormal:byte
extern aPosition:byte
extern aPositiont_1:byte
extern aPsize:byte
extern aSample:byte
extern aTangent:byte
extern aTessfactor:byte
extern aTexcoord:byte
extern aUnknown_0:byte
public ?GetSemanticName@D3DXShader@@YGPBDE@Z
public loc_76f9b6
public loc_76f9bd
public loc_76f9c4
public loc_76f9cb
public loc_76f9d2
public loc_76f9d9
public loc_76f9e0
public loc_76f9e7
public loc_76f9ee
public loc_76f9f5
public loc_76f9fc
public loc_76fa03
public loc_76fa0a
public loc_76fa11
public loc_76fa18
public loc_76fa1d
public loc_76fa20
.text segment byte public use32 'CODE'
?GetSemanticName@D3DXShader@@YGPBDE@Z:
movzx eax, byte ptr [esp + 4]
cmp eax, 0Dh
db 077h,069h ; ja 0x76fa18
db 0FFh,024h,085h ; jmp dword ptr [eax*4 + 0x76fa20]
dd offset loc_76fa20
loc_76f9b6:
mov eax, offset aPosition
jmp short loc_76fa1d
loc_76f9bd:
mov eax, offset aBlendweight
jmp short loc_76fa1d
loc_76f9c4:
mov eax, offset aBlendindices
jmp short loc_76fa1d
loc_76f9cb:
mov eax, offset aNormal
jmp short loc_76fa1d
loc_76f9d2:
mov eax, offset aPsize
jmp short loc_76fa1d
loc_76f9d9:
mov eax, offset aTexcoord
jmp short loc_76fa1d
loc_76f9e0:
mov eax, offset aTangent
jmp short loc_76fa1d
loc_76f9e7:
mov eax, offset aBinormal
jmp short loc_76fa1d
loc_76f9ee:
mov eax, offset aTessfactor
jmp short loc_76fa1d
loc_76f9f5:
mov eax, offset aPositiont_1
jmp short loc_76fa1d
loc_76f9fc:
mov eax, offset aColor
jmp short loc_76fa1d
loc_76fa03:
mov eax, offset aDepth
jmp short loc_76fa1d
loc_76fa0a:
mov eax, offset aFog
jmp short loc_76fa1d
loc_76fa11:
mov eax, offset aSample
jmp short loc_76fa1d
loc_76fa18:
mov eax, offset aUnknown_0
loc_76fa1d:
ret 4
loc_76fa20:
dd offset loc_76f9b6
dd offset loc_76f9bd
dd offset loc_76f9c4
dd offset loc_76f9cb
dd offset loc_76f9d2
dd offset loc_76f9d9
dd offset loc_76f9e0
dd offset loc_76f9e7
dd offset loc_76f9ee
dd offset loc_76f9f5
dd offset loc_76f9fc
dd offset loc_76fa0a
dd offset loc_76fa03
dd offset loc_76fa11
.text ends
end
